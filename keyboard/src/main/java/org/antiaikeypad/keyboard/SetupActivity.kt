// SPDX-License-Identifier: Apache-2.0
package org.antiaikeypad.keyboard

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.provider.Settings
import android.text.InputType
import android.util.TypedValue
import android.view.inputmethod.InputMethodManager
import android.widget.Button
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

/** Launcher screen: explains the keypad and walks the user through enabling it. */
class SetupActivity : Activity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val pad = dp(20)
        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(pad, pad, pad, pad)
        }

        column.addView(text(R.string.setup_title, 26f))
        column.addView(text(R.string.setup_intro, 16f))
        column.addView(button(R.string.setup_step1) {
            startActivity(Intent(Settings.ACTION_INPUT_METHOD_SETTINGS))
        })
        column.addView(button(R.string.setup_step2) {
            (getSystemService(INPUT_METHOD_SERVICE) as InputMethodManager).showInputMethodPicker()
        })
        column.addView(text(R.string.setup_try, 16f))
        column.addView(EditText(this).apply {
            setHint(R.string.setup_hint)
            inputType = InputType.TYPE_CLASS_NUMBER or InputType.TYPE_NUMBER_VARIATION_PASSWORD
        })
        column.addView(text(R.string.setup_footer, 14f))

        setContentView(ScrollView(this).apply { addView(column) })
    }

    private fun text(resId: Int, sizeSp: Float) = TextView(this).apply {
        setText(resId)
        setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp)
        setPadding(0, dp(8), 0, dp(8))
    }

    private fun button(resId: Int, onClick: () -> Unit) = Button(this).apply {
        setText(resId)
        isAllCaps = false
        setOnClickListener { onClick() }
    }

    private fun dp(value: Int): Int =
        TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value.toFloat(), resources.displayMetrics).toInt()
}
