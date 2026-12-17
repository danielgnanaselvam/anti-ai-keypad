# Architecture

> **Development note:** this app is to defeat the Sharingan of the AI.
> AI can now read a PIN just by watching hand movements, the way the Sharingan copies every move it sees.
> Anti-AI Keypad makes every move worthless to copy: the eye sees the finger, but never the digit.

```
┌──────────────────────────── keyboard (app) ────────────────────────────┐
│ SetupActivity      onboarding: enable + select keyboard, test field    │
│ KeypadImeService   InputMethodService: top bar + keypad,               │
│                    commits digits to the focused field, FLAG_SECURE    │
└───────────────────────────────┬────────────────────────────────────────┘
                                │ depends on
┌───────────────────────────── core (library) ───────────────────────────┐
│ ShuffleEngine        Fisher-Yates permutation of 0-9 with SecureRandom │
│ ScrambledKeypadView  4x3 grid: 10 digit keys + Delete + Enter;         │
│                      reads digit → notifies listener → reshuffles      │
└────────────────────────────────────────────────────────────────────────┘
```

## Key press flow

1. User taps the key at position *p*
2. `ScrambledKeypadView` reads `layout[p]` → digit *d*
3. Same haptic feedback for every key
4. `Listener.onDigit(d)` → IME commits *d* to the focused field
5. `reshuffle()` draws a new layout and relabels all digit keys instantly

## Why plain Android Views (no AppCompat or Compose)?

Zero third-party runtime dependencies means a smaller attack surface, an easier audit and F-Droid compatibility. The UI is simple enough not to need a framework.

## iOS

```
ios/AntiAIKeypadKit/   Swift package: ShuffleEngine (SystemRandomNumberGenerator)
                       + ScrambledKeypadView (UIKit)
ios/App/project.yml    XcodeGen spec → host app + keyboard extension
ios/App/App/           SwiftUI host app: setup guide + in-app demo keypad
ios/App/Keyboard/      UIInputViewController keyboard extension (no Full Access)
```

Same design as Android: the view reads the digit at the tapped position, notifies its delegate, then reshuffles.

## Planned modules

- `applock`: app locker reusing `ScrambledKeypadView`
- An embeddable keypad library for third-party apps
