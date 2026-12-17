// SPDX-License-Identifier: Apache-2.0
import SwiftUI
import UIKit
import AntiAIKeypadKit

/// Host app: explains the keyboard, guides setup and offers an in-app demo
/// (the demo also lets contributors test the keypad in the Simulator).
struct SetupView: View {
    @State private var testInput = ""
    @State private var demoInput = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Anti-AI Keypad").font(.largeTitle).bold()

                Text("A numeric keyboard whose digits move to random positions after every press. Cameras, smartwatches and motion sensors can still see where your finger goes, but no longer which digit you typed.")

                Text("Set up").font(.headline)
                Text("Settings → General → Keyboard → Keyboards → Add New Keyboard → Anti-AI Keypad.\n\nDo NOT turn on \"Allow Full Access\": without it, iOS blocks this keyboard from the internet.")

                Button("Open Settings") {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        UIApplication.shared.open(url)
                    }
                }
                .buttonStyle(.borderedProminent)

                Text("Try the keyboard").font(.headline)
                TextField("Tap here, then switch with 🌐", text: $testInput)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)

                Text("In-app demo").font(.headline)
                Text(demoInput.isEmpty ? "Typed: —" : "Typed: \(demoInput)")
                    .font(.system(.title3, design: .monospaced))
                KeypadDemo(input: $demoInput)
                    .frame(height: 260)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Text("Limits on iPhone").font(.headline)
                Text("iOS always uses Apple's own keyboard in password fields and phone-number fields, so this keyboard works in normal number fields such as many OTP boxes. Open source under Apache-2.0.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
    }
}

/// SwiftUI wrapper around the shared keypad view.
struct KeypadDemo: UIViewRepresentable {
    @Binding var input: String

    func makeCoordinator() -> Coordinator { Coordinator(input: $input) }

    func makeUIView(context: Context) -> ScrambledKeypadView {
        let view = ScrambledKeypadView()
        view.delegate = context.coordinator
        return view
    }

    func updateUIView(_ uiView: ScrambledKeypadView, context: Context) {}

    final class Coordinator: ScrambledKeypadViewDelegate {
        private var input: Binding<String>

        init(input: Binding<String>) { self.input = input }

        func keypad(_ keypad: ScrambledKeypadView, didTapDigit digit: Int) {
            input.wrappedValue.append(String(digit))
        }

        func keypadDidTapDelete(_ keypad: ScrambledKeypadView) {
            if !input.wrappedValue.isEmpty { input.wrappedValue.removeLast() }
        }

        func keypadDidLongPressDelete(_ keypad: ScrambledKeypadView) {
            input.wrappedValue = ""
        }

        func keypadDidTapEnter(_ keypad: ScrambledKeypadView) {}
    }
}
