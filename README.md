# Anti-AI Keypad

[![CI](https://github.com/danielgnanaselvam/anti-ai-keypad/actions/workflows/ci.yml/badge.svg)](https://github.com/danielgnanaselvam/anti-ai-keypad/actions/workflows/ci.yml)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

**A numeric keypad whose digits move to random positions after every press, so AI can't steal your PIN from your hand movements.**

Scammers film people entering ATM PINs, phone passcodes and UPI PINs. AI models can now work out the digits from finger and hand movement alone: video of your hand, smartwatch motion sensors, or the phone's own gyroscope. All of these reveal *where* your finger went.

Anti-AI Keypad makes position meaningless. The layout starts scrambled and reshuffles after every digit, so even a perfect read of your finger positions gives the attacker a random number.

## Project status: pre-alpha, testers and contributors wanted

| Platform | Status | Help needed |
|---|---|---|
| **Android** | v0.1 code complete, being tested by the maintainer | Device testing on more phones and Android versions; compatibility reports for banking/UPI/OTP apps |
| **iOS** | v0.1 code written but **never compiled or tested** (the maintainer has no Mac) | 🙋 **Developers with a Mac:** build it, test it, fix the bugs. See [ios/README.md](ios/README.md) |

New here? Read [TESTING.md](TESTING.md) and [CONTRIBUTING.md](CONTRIBUTING.md).

## Features

- Scrambled starting layout, reshuffled after **every** digit press
- Cryptographically secure randomness
- Identical key size and feedback for every key: only the labels move
- Instant relabelling with no animation that could be filmed
- Screenshots and recording blocked on Android; labels hidden during screen recording on iOS
- **No network access.** Android has no internet permission; iOS runs without "Full Access", so the OS blocks the network. CI enforces both.
- **No third-party runtime dependencies**
- 100% open source under Apache-2.0, free for anyone, including banks and fintech apps, to use and embed

## What it protects against, and what it doesn't

| Threat | Protected? |
|---|---|
| AI inference from hand/finger video (screen not visible) | ✅ |
| Smartwatch or phone motion-sensor PIN inference | ✅ |
| Smudge or thermal traces on the screen | ✅ |
| A camera that can see the screen *and* the digits | ❌ (use a privacy screen filter) |
| Malware with Accessibility or root access | ❌ |

Full analysis: [docs/THREAT_MODEL.md](docs/THREAT_MODEL.md)

## Where it works

| Use | Android | iOS |
|---|---|---|
| OTP fields | ✅ | ✅ in normal number fields |
| App PINs and bank logins using the system keyboard | ✅ | ❌ in password fields (iOS forces Apple's keyboard) |
| Apps with their own built-in keypad (many banks, UPI) | ❌ (needs the app to embed this library) | ❌ (same) |
| Device lock screen | ❌ (needs an OS-level patch) | ❌ (Apple only) |

The long-term goal is for banks, NPCI and OS makers to adopt scrambled keypads directly. That's why the project is Apache-2.0: anyone can embed it, free.

## Install (Android, pre-release)

Download the debug APK from the latest [CI run](https://github.com/danielgnanaselvam/anti-ai-keypad/actions) artifacts, then:

1. Install and open **Anti-AI Keypad**
2. Tap **Enable Anti-AI Keypad** and switch it on in system settings
3. In any PIN or OTP field, switch to Anti-AI Keypad
4. Tap **Switch keyboard** on the keypad to return to your normal keyboard

## Build from source

**Android:** Android Studio, or JDK 17 plus the Android SDK.
```bash
./gradlew test assembleDebug
# APK: keyboard/build/outputs/apk/debug/keyboard-debug.apk
```

**iOS:** a Mac with Xcode. See [ios/README.md](ios/README.md).

## Project structure

```
core/       Android: shuffle engine + scrambled keypad view
keyboard/   Android: system keyboard (IME) app
ios/        iOS: Swift package (AntiAIKeypadKit) + keyboard extension + host app
docs/       Threat model and architecture
```

## Contributing

Code, device testing, translations and security review are all welcome. See [CONTRIBUTING.md](CONTRIBUTING.md), [TESTING.md](TESTING.md) and the issues labelled [`good first issue`](https://github.com/danielgnanaselvam/anti-ai-keypad/labels/good%20first%20issue).

Found a vulnerability? Please report it privately: see [SECURITY.md](SECURITY.md).

## License

Copyright 2026 Anti-AI Keypad contributors

Licensed under the [Apache License, Version 2.0](LICENSE). You may use, modify and embed this code, including in commercial and closed-source apps, under the terms of that license.

---

## Closing note

This app is to defeat the Sharingan of the AI. No way I am letting AI get a Sharingan before me 😂

— Daniel, A Vibe Coder from Bangalore
