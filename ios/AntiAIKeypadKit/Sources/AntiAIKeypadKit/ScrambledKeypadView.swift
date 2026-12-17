// SPDX-License-Identifier: Apache-2.0
#if canImport(UIKit)
import UIKit

public protocol ScrambledKeypadViewDelegate: AnyObject {
    func keypad(_ keypad: ScrambledKeypadView, didTapDigit digit: Int)
    func keypadDidTapDelete(_ keypad: ScrambledKeypadView)
    func keypadDidLongPressDelete(_ keypad: ScrambledKeypadView)
    func keypadDidTapEnter(_ keypad: ScrambledKeypadView)
}

public extension ScrambledKeypadViewDelegate {
    func keypadDidLongPressDelete(_ keypad: ScrambledKeypadView) {}
}

/// Numeric keypad whose digit positions are randomised when shown and,
/// by default, re-randomised after EVERY digit press.
///
/// Design rules (see docs/THREAT_MODEL.md):
///  - Key geometry, size and press feedback are identical for every key; only labels move.
///  - Labels change instantly, never animated.
///  - Delete and Enter stay in fixed positions; they carry no secret.
public final class ScrambledKeypadView: UIView {

    public weak var delegate: ScrambledKeypadViewDelegate?

    /// If true (default) the layout is reshuffled after every digit press.
    public var reshuffleOnEveryPress = true

    /// Called on every key press (all keys alike), e.g. to play an input click.
    public var onKeyFeedback: (() -> Void)?

    /// Hides digit labels (e.g. while the screen is being recorded or mirrored).
    public var labelsHidden = false {
        didSet { applyLayout() }
    }

    private let engine = ShuffleEngine()
    private var layout: [Int]
    private var digitButtons: [KeyButton] = []

    private static let keyHeight: CGFloat = 56
    private static let spacing: CGFloat = 8

    public override init(frame: CGRect) {
        layout = engine.shuffledDigits()
        super.init(frame: frame)
        build()
    }

    public required init?(coder: NSCoder) {
        layout = engine.shuffledDigits()
        super.init(coder: coder)
        build()
    }

    public override var intrinsicContentSize: CGSize {
        let height = 4 * Self.keyHeight + 5 * Self.spacing
        return CGSize(width: UIView.noIntrinsicMetric, height: height)
    }

    /// Draws a fresh random layout. Call whenever the keypad is shown.
    public func reshuffle() {
        layout = engine.shuffledDigits()
        applyLayout()
    }

    // MARK: - Building

    private func build() {
        backgroundColor = UIColor(white: 0.12, alpha: 1)

        let column = UIStackView()
        column.axis = .vertical
        column.distribution = .fillEqually
        column.spacing = Self.spacing
        column.translatesAutoresizingMaskIntoConstraints = false
        addSubview(column)
        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: topAnchor, constant: Self.spacing),
            column.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -Self.spacing),
            column.leadingAnchor.constraint(equalTo: leadingAnchor, constant: Self.spacing),
            column.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -Self.spacing),
        ])

        for _ in 0..<3 {
            column.addArrangedSubview(row([newDigitKey(), newDigitKey(), newDigitKey()]))
        }

        let delete = newActionKey(title: "⌫", accessibilityLabel: "Delete", action: #selector(deleteTapped))
        let longPress = UILongPressGestureRecognizer(target: self, action: #selector(deleteLongPressed(_:)))
        delete.addGestureRecognizer(longPress)
        let enter = newActionKey(title: "OK", accessibilityLabel: "Enter", action: #selector(enterTapped))
        column.addArrangedSubview(row([delete, newDigitKey(), enter]))

        applyLayout()
    }

    private func row(_ keys: [UIView]) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: keys)
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.spacing = Self.spacing
        return stack
    }

    private func newDigitKey() -> KeyButton {
        let button = KeyButton()
        button.tag = digitButtons.count // position index
        button.addTarget(self, action: #selector(digitTapped(_:)), for: .touchUpInside)
        digitButtons.append(button)
        return button
    }

    private func newActionKey(title: String, accessibilityLabel: String, action: Selector) -> KeyButton {
        let button = KeyButton()
        button.setTitle(title, for: .normal)
        button.accessibilityLabel = accessibilityLabel
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    private func applyLayout() {
        UIView.performWithoutAnimation {
            for (position, button) in digitButtons.enumerated() {
                button.setTitle(labelsHidden ? "•" : String(layout[position]), for: .normal)
                button.layoutIfNeeded()
            }
        }
    }

    // MARK: - Actions

    @objc private func digitTapped(_ sender: UIButton) {
        guard !labelsHidden else { return }
        // Read the digit BEFORE reshuffling.
        let digit = layout[sender.tag]
        onKeyFeedback?()
        delegate?.keypad(self, didTapDigit: digit)
        if reshuffleOnEveryPress { reshuffle() }
    }

    @objc private func deleteTapped() {
        onKeyFeedback?()
        delegate?.keypadDidTapDelete(self)
    }

    @objc private func deleteLongPressed(_ recognizer: UILongPressGestureRecognizer) {
        guard recognizer.state == .began else { return }
        onKeyFeedback?()
        delegate?.keypadDidLongPressDelete(self)
    }

    @objc private func enterTapped() {
        onKeyFeedback?()
        delegate?.keypadDidTapEnter(self)
    }
}

/// Identical-looking key for every position.
final class KeyButton: UIButton {

    private let normalColor = UIColor(white: 0.18, alpha: 1)
    private let pressedColor = UIColor(white: 0.29, alpha: 1)

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = normalColor
        layer.cornerRadius = 10
        setTitleColor(.white, for: .normal)
        titleLabel?.font = .systemFont(ofSize: 26, weight: .bold)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not supported")
    }

    override var isHighlighted: Bool {
        didSet { backgroundColor = isHighlighted ? pressedColor : normalColor }
    }
}
#endif
