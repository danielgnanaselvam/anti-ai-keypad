// SPDX-License-Identifier: Apache-2.0
package org.antiaikeypad.keyboard

import android.content.Context
import android.graphics.Color
import android.inputmethodservice.InputMethodService
import android.os.Build
import android.util.TypedValue
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.WindowManager
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.LinearLayout
import android.widget.TextView
import org.antiaikeypad.core.ScrambledKeypadView

/**
 * System keyboard (IME) that shows the scrambled numeric keypad.
 * Works in any app field that uses the system keyboard: OTPs, PINs, bank logins.
 *
 * Privacy rules: never log, store or transmit input. No network permission exists.
 */
class KeypadImeService : InputMethodService() {

    private var keypad: ScrambledKeypadView? = null

    override fun onCreate() {
        super.onCreate()
        // Block screenshots and screen recording of the keypad.
        window.window?.setFlags(
            WindowManager.LayoutParams.FLAG_SECURE,
            WindowManager.LayoutParams.FLAG_SECURE,
        )
    }

    override fun onCreateInputView(): View {
        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#1E1E1E"))
        }
        root.addView(topBar(this))

        val view = ScrambledKeypadView(this)
        view.listener = object : ScrambledKeypadView.Listener {
            override fun onDigit(digit: Int) {
                currentInputConnection?.commitText(digit.toString(), 1)
            }

            override fun onDelete() {
                val ic = currentInputConnection ?: return
                val selected = ic.getSelectedText(0)
                if (!selected.isNullOrEmpty()) ic.commitText("", 1) else ic.deleteSurroundingText(1, 0)
            }

            override fun onClear() {
                val ic = currentInputConnection ?: return
                ic.deleteSurroundingText(Int.MAX_VALUE / 2, 0)
            }

            override fun onEnter() {
                val ic = currentInputConnection ?: return
                val action = (currentInputEditorInfo?.imeOptions ?: 0) and EditorInfo.IME_MASK_ACTION
                if (action != EditorInfo.IME_ACTION_NONE && action != EditorInfo.IME_ACTION_UNSPECIFIED) {
                    ic.performEditorAction(action)
                } else {
                    sendDownUpKeyEvents(KeyEvent.KEYCODE_ENTER)
                }
            }
        }
        keypad = view
        root.addView(view)
        return root
    }

    override fun onStartInputView(info: EditorInfo?, restarting: Boolean) {
        super.onStartInputView(info, restarting)
        // Fresh random layout every time the keypad appears.
        keypad?.reshuffle()
    }

    override fun onEvaluateFullscreenMode(): Boolean = false

    private fun topBar(context: Context): View {
        val pad = dp(8)
        val title = TextView(context).apply {
            text = getString(R.string.ime_name)
            setTextColor(Color.parseColor("#9E9E9E"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        }
        val switch = TextView(context).apply {
            text = getString(R.string.switch_keyboard)
            setTextColor(Color.parseColor("#00C2A8"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f)
            setPadding(pad, pad, pad, pad)
            isClickable = true
            setOnClickListener { switchKeyboard() }
        }
        return LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(12), 0, dp(4), 0)
            addView(title)
            addView(switch)
        }
    }

    private fun switchKeyboard() {
        val switched = Build.VERSION.SDK_INT >= Build.VERSION_CODES.P && switchToPreviousInputMethod()
        if (!switched) {
            (getSystemService(INPUT_METHOD_SERVICE) as InputMethodManager).showInputMethodPicker()
        }
    }

    private fun dp(value: Int): Int =
        TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value.toFloat(), resources.displayMetrics).toInt()
}
