# Threat Model

## Problem

AI models can infer typed PINs from **where the finger goes**:

- Video of the hand or wrist, even when the screen itself isn't visible
- Smartwatch accelerometer and gyroscope data
- The phone's own motion sensors (tilt and vibration per tap)
- Tap sounds
- Smudge and thermal traces

On a fixed keypad, position equals digit, so these leaks reveal the PIN.

## Defence

Separate position from digit:

1. **Scrambled start:** a random layout every time the keypad appears
2. **Reshuffle after every digit press:** each tap position is statistically independent of the digit typed. An attacker with a perfect position trace still learns nothing about the digits.

## Design rules and why they exist

| Rule | Leak it prevents |
|---|---|
| `SecureRandom` only | Predictable layouts that a model could learn |
| Identical key size, grid, haptics, sound | Fingerprinting which key holds which digit |
| Instant relabel, no animation | Filmed animations revealing the layout |
| Delete/Enter fixed | None (they carry no secret); keeps usability |
| FLAG_SECURE | Screenshots and screen recordings showing labels |
| No network permission | Exfiltration of typed input |
| No runtime dependencies | Supply-chain injection |
| No logging or storage of input | Local forensic recovery |

## Residual risks (out of scope or partial)

- **Screen visible to a camera:** the attacker reads the digits directly. Mitigation: privacy filters; a future "hide labels until touch" mode.
- **Eye tracking:** users visibly search for each digit on a scrambled pad. A front-facing camera could in principle infer targets. Mitigation under study (v0.2).
- **Search-time timing:** time per press varies with where the digit lands. This leaks little, because layouts are uniform and independent, but it is open for research.
- **Malicious Accessibility services or root:** these can read input regardless of layout.
- **Accessibility vs secrecy:** TalkBack announces key labels, which helps blind users but voices the layout. Users must choose; not solved yet.
- **Apps with their own keypad, and the device lock screen:** outside an app's control.
