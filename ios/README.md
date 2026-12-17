# Anti-AI Keypad for iOS

> ⚠️ **Status: UNTESTED.** This code has never been compiled. The maintainer has no Mac or iPhone.
> **iOS developers wanted:** please build it, test it and send fixes. Every bug found is welcome.

## What's here

| Path | What |
|---|---|
| `AntiAIKeypadKit/` | Swift package: `ShuffleEngine` (CSPRNG) + `ScrambledKeypadView` (UIKit), with unit tests |
| `App/project.yml` | [XcodeGen](https://github.com/yonaskolb/XcodeGen) spec for the host app + keyboard extension |
| `App/App/` | SwiftUI host app: setup guide + in-app demo keypad (usable in the Simulator) |
| `App/Keyboard/` | Custom keyboard extension (`UIInputViewController`) |

## Build

Requirements: a Mac with a recent Xcode, and XcodeGen (`brew install xcodegen`).

```bash
# 1. Unit tests for the shared logic
cd ios/AntiAIKeypadKit
swift test

# 2. Generate and open the Xcode project
cd ../App
xcodegen generate
open AntiAIKeypad.xcodeproj
```

Select the **AntiAIKeypad** scheme and run it on a Simulator or an iPhone. For a real device, set your own Team in Signing & Capabilities; a free Apple ID works for personal testing. The generated `.xcodeproj` is not committed; `project.yml` is the source of truth.

## Known iOS limits (OS rules, not bugs)

- iOS forces Apple's keyboard in **secure (password) fields** and **phone-pad fields**. This keyboard works in normal number fields, such as many OTP boxes.
- iOS doesn't let apps **block screenshots**. Instead, digit labels are hidden (`•`) while the screen is recorded or mirrored.
- Third-party apps can't lock other apps or change the lock screen.
- **No Full Access:** `RequestsOpenAccess` is `false`, so iOS denies the keyboard all network access. This must never change.

## Things most likely to need fixing (good first tasks)

1. First compile errors (Swift/UIKit API details, XcodeGen settings)
2. `UIDevice.current.playInputClick()` behaviour without Full Access
3. Keyboard height and layout on different iPhones and in landscape
4. `UIScreen.capturedDidChangeNotification` handling inside the extension
5. Dark/light appearance

Testing checklist: see [../TESTING.md](../TESTING.md).
