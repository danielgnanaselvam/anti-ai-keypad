# Roadmap

## v0.1: Keyboard MVP (current)
- [x] Shuffle engine with SecureRandom and unit tests
- [x] Scrambled keypad view, reshuffled after every press
- [x] System keyboard (IME) with setup screen
- [x] FLAG_SECURE, no network permission, CI enforcement

## v0.1-ios: iOS (code written, untested, help wanted)
- [x] Swift package: shuffle engine and scrambled keypad view, with tests
- [x] Keyboard extension (no Full Access) and SwiftUI host app with demo
- [ ] First successful build on a Mac (CI runs it on macOS)
- [ ] Tested on a real iPhone
- [ ] TestFlight beta

## v0.2: Hardening and usability
- [ ] Option: briefly show the layout, then hide labels until touch (counters eye-tracking)
- [ ] Settings: reshuffle every press vs per session; key size; haptics on/off
- [ ] Compatibility list: banking, UPI and OTP apps (community-tested)
- [ ] Accessibility review (TalkBack behaviour vs layout secrecy trade-off)
- [ ] Translations: Hindi, Tamil, Kannada, Telugu, Malayalam and more (via Weblate)

## v0.3: App Lock
- [ ] `applock` module: lock chosen apps behind the scrambled keypad
- [ ] Uses Usage Access plus an overlay (no Accessibility API, for Play Store policy)
- [ ] PIN stored only as a salted hash (PBKDF2/Argon2) in Android Keystore-backed storage

## v1.0: Release
- [ ] Reproducible builds
- [ ] F-Droid release
- [ ] Google Play release
- [ ] Independent security review

## Later
- [ ] Embeddable keypad library for banking, fintech and wallet apps (Android AAR + Swift package)
- [ ] Proposal to NPCI / RBI / Indian banks to adopt scrambled PIN pads
- [ ] OS-level patch for the device lock screen (LineageOS / GrapheneOS / AOSP)
