# Testing Guide

No special skills are needed for most of this. Every test report helps.

**How to report:** open a new issue → **Device test report**, and paste the checklist with ✅ / ❌ / notes.

## Android

### Install
- Download the debug APK from the latest CI run (Actions tab → latest run → Artifacts), or build it: `./gradlew assembleDebug`
- Allow "install unknown apps" for your browser or file manager if asked

### Checklist
**Setup**
- [ ] App opens; the setup screen text is readable
- [ ] "Enable Anti-AI Keypad" opens system keyboard settings; it can be enabled
- [ ] "Switch to Anti-AI Keypad" shows the keyboard picker

**Keypad behaviour**
- [ ] Layout is different every time the keypad appears
- [ ] Layout reshuffles after **every** digit press
- [ ] The typed digit is the one shown on the key you tapped (check carefully, 20+ presses)
- [ ] Delete removes one digit; long-press Delete clears the field
- [ ] OK submits or moves to the next field
- [ ] "Switch keyboard" returns to your normal keyboard
- [ ] All keys are the same size; vibration feels identical on every key
- [ ] Screenshot while the keypad is open → keypad area is black or blocked
- [ ] Screen recording → keypad is not visible in the recording

**Real-world fields** (list app name + result)
- [ ] SMS/OTP fields (e.g. login OTPs)
- [ ] Banking app login PIN / MPIN
- [ ] UPI apps (expected: UPI PIN screen uses its own keypad)
- [ ] App PIN fields in other apps

**Device info:** phone model, Android version, launcher/skin (One UI, MIUI, etc.)

## iOS (needs a Mac with Xcode, see ios/README.md)

**Build**
- [ ] `swift test` passes in `ios/AntiAIKeypadKit`
- [ ] `xcodegen generate` works; the project builds for the Simulator
- [ ] Runs on a real iPhone (free Apple ID signing is fine)

**Keypad behaviour**
- [ ] In-app demo keypad: reshuffles after every press; typed digits are correct
- [ ] Keyboard can be added in Settings → General → Keyboard → Keyboards
- [ ] Works in a normal number field; 🌐 switches keyboards
- [ ] iOS swaps to the system keyboard in password fields (expected)
- [ ] Screen recording or AirPlay mirroring → digit labels turn into "•"
- [ ] Keyboard click sound plays (if Keyboard Clicks is on in Settings), identical for all keys
- [ ] "Allow Full Access" is **not** offered or requested

**Device info:** iPhone model, iOS version
