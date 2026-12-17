// SPDX-License-Identifier: Apache-2.0
package org.antiaikeypad.core

import android.content.Context
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.util.AttributeSet
import android.util.TypedValue
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.widget.Button
import android.widget.LinearLayout

/**
 * Numeric keypad whose digit positions are randomised when shown and,
 * by default, re-randomised after EVERY digit press.
 *
 * Design rules (see docs/THREAT_MODEL.md):
 *  - Key geometry, size, haptics and sound are identical for every key;
 *    only the labels move.
 *  - Labels change instantly (no animation that could be filmed).
 *  - Delete and Enter stay in fixed positions; they carry no secret.
 */
class ScrambledKeypadView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
) : LinearLayout(context, attrs) {

    interface Listener {
        fun onDigit(digit: Int)
        fun onDelete()
        fun onClear() {}
        fun onEnter()
    }

    var listener: Listener? = null

    /** If true (default) the layout is reshuffled after every digit press. */
    var reshuffleOnEveryPress: Boolean = true

    private val engine = ShuffleEngine()
    private val digitKeys = ArrayList<Button>(ShuffleEngine.DIGIT_COUNT)
    private var layout: List<Int> = engine.shuffledDigits()

    init {
        orientation = VERTICAL
        setBackgroundColor(COLOR_BACKGROUND)
        val pad = dp(6)
        setPadding(pad, pad, pad, pad)

        repeat(3) {
            val row = newRow()
            repeat(3) { row.addView(newDigitKey(), keyParams()) }
            addView(row, rowParams())
        }

        val lastRow = newRow()
        lastRow.addView(
            newActionKey("⌫", "Delete") { listener?.onDelete() }.apply {
                setOnLongClickListener {
                    it.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP)
                    listener?.onClear()
                    true
                }
            },
            keyParams(),
        )
        lastRow.addView(newDigitKey(), keyParams())
        lastRow.addView(newActionKey("OK", "Enter") { listener?.onEnter() }, keyParams())
        addView(lastRow, rowParams())

        applyLayout()
    }

    /** Draws a fresh random layout. Call whenever the keypad is shown. */
    fun reshuffle() {
        layout = engine.shuffledDigits()
        applyLayout()
    }

    private fun applyLayout() {
        digitKeys.forEachIndexed { index, button -> button.text = layout[index].toString() }
    }

    private fun newDigitKey(): Button {
        val position = digitKeys.size
        val button = baseKey()
        button.setOnClickListener { view ->
            // Read the digit BEFORE reshuffling.
            val digit = layout[position]
            view.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP)
            listener?.onDigit(digit)
            if (reshuffleOnEveryPress) reshuffle()
        }
        digitKeys.add(button)
        return button
    }

    private fun newActionKey(label: String, description: String, onPress: () -> Unit): Button =
        baseKey().apply {
            text = label
            contentDescription = description
            setOnClickListener { view ->
                view.performHapticFeedback(HapticFeedbackConstants.KEYBOARD_TAP)
                onPress()
            }
        }

    private fun baseKey(): Button = Button(context).apply {
        isAllCaps = false
        isSoundEffectsEnabled = false
        stateListAnimator = null
        minWidth = 0
        minimumWidth = 0
        minHeight = dp(KEY_HEIGHT_DP)
        minimumHeight = dp(KEY_HEIGHT_DP)
        setTextColor(Color.WHITE)
        setTextSize(TypedValue.COMPLEX_UNIT_SP, 26f)
        typeface = Typeface.DEFAULT_BOLD
        gravity = Gravity.CENTER
        background = keyBackground()
    }

    private fun keyBackground(): StateListDrawable {
        fun shape(color: Int) = GradientDrawable().apply {
            cornerRadius = dp(10).toFloat()
            setColor(color)
        }
        return StateListDrawable().apply {
            addState(intArrayOf(android.R.attr.state_pressed), shape(COLOR_KEY_PRESSED))
            addState(intArrayOf(), shape(COLOR_KEY))
        }
    }

    private fun newRow() = LinearLayout(context).apply { orientation = HORIZONTAL }

    private fun rowParams() = LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT)

    private fun keyParams() = LayoutParams(0, dp(KEY_HEIGHT_DP), 1f).apply {
        val m = dp(4)
        setMargins(m, m, m, m)
    }

    private fun dp(value: Int): Int =
        TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value.toFloat(), resources.displayMetrics).toInt()

    private companion object {
        const val KEY_HEIGHT_DP = 56
        val COLOR_BACKGROUND = Color.parseColor("#1E1E1E")
        val COLOR_KEY = Color.parseColor("#2E2E2E")
        val COLOR_KEY_PRESSED = Color.parseColor("#4A4A4A")
    }
}
