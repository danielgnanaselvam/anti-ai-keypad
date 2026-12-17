// SPDX-License-Identifier: Apache-2.0
import UIKit
import AntiAIKeypadKit

/// Input view that allows standard keyboard click sounds.
final class KeypadInputView: UIInputView, UIInputViewAudioFeedback {
    var enableInputClicksWhenVisible: Bool { true }
}

/// Custom keyboard extension showing the scrambled numeric keypad.
///
/// iOS limits (by design of the OS):
///  - Not used in secure (password) fields or phone-pad fields: iOS forces its own keyboard there.
///  - Cannot block screenshots; labels are hidden while the screen is recorded or mirrored.
/// Privacy: RequestsOpenAccess = false, so iOS denies this keyboard all network access.
final class KeyboardViewController: UIInputViewController, ScrambledKeypadViewDelegate {

    private let keypad = ScrambledKeypadView()
    private let nextKeyboardButton = UIButton(type: .system)

    override func loadView() {
        view = KeypadInputView(frame: .zero, inputViewStyle: .keyboard)
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        keypad.delegate = self
        keypad.onKeyFeedback = { UIDevice.current.playInputClick() }

        nextKeyboardButton.setTitle("🌐 Next keyboard", for: .normal)
        nextKeyboardButton.addTarget(self, action: #selector(handleInputModeList(from:with:)), for: .allTouchEvents)

        let title = UILabel()
        title.text = "Anti-AI Keypad"
        title.textColor = .lightGray
        title.font = .systemFont(ofSize: 13)

        let bar = UIStackView(arrangedSubviews: [title, UIView(), nextKeyboardButton])
        bar.axis = .horizontal
        bar.isLayoutMarginsRelativeArrangement = true
        bar.layoutMargins = UIEdgeInsets(top: 4, left: 12, bottom: 0, right: 8)

        let column = UIStackView(arrangedSubviews: [bar, keypad])
        column.axis = .vertical
        column.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(column)
        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: view.topAnchor),
            column.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            column.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            column.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(updateCaptureState),
            name: UIScreen.capturedDidChangeNotification,
            object: nil
        )
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        keypad.reshuffle() // fresh layout every time the keyboard appears
        updateCaptureState()
    }

    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        nextKeyboardButton.isHidden = !needsInputModeSwitchKey
    }

    @objc private func updateCaptureState() {
        let screen = view.window?.windowScene?.screen ?? UIScreen.main
        keypad.labelsHidden = screen.isCaptured
    }

    // MARK: - ScrambledKeypadViewDelegate

    func keypad(_ keypad: ScrambledKeypadView, didTapDigit digit: Int) {
        textDocumentProxy.insertText(String(digit))
    }

    func keypadDidTapDelete(_ keypad: ScrambledKeypadView) {
        textDocumentProxy.deleteBackward()
    }

    func keypadDidLongPressDelete(_ keypad: ScrambledKeypadView) {
        var remaining = 64
        while remaining > 0, let before = textDocumentProxy.documentContextBeforeInput, !before.isEmpty {
            textDocumentProxy.deleteBackward()
            remaining -= 1
        }
    }

    func keypadDidTapEnter(_ keypad: ScrambledKeypadView) {
        textDocumentProxy.insertText("\n")
    }
}
