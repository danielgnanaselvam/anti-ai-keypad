# Contributing to Anti-AI Keypad

Thank you for helping. This app handles PINs, OTPs and bank passcodes, so the security rules below are strict and non-negotiable. Everything else is friendly and flexible.

## Ways to contribute

- **iOS developers with a Mac (most needed):** the iOS version has never been compiled. Build it, test it and fix it. See [ios/README.md](ios/README.md)
- **Device testing:** follow [TESTING.md](TESTING.md) and file a *Device test report* issue
- **Code:** pick an issue labelled `good first issue` or `help wanted`
- **Translations:** setup screen strings in `keyboard/src/main/res/values/strings.xml`
- **Security review:** read the code against [docs/THREAT_MODEL.md](docs/THREAT_MODEL.md)
- **Docs:** improve explanations, screenshots and guides

## Workflow

1. Comment on the issue you want to work on, so nobody duplicates effort
2. Fork the repo and create a branch: `git checkout -b fix/short-description`
3. Make your change and run `./gradlew test lint assembleDebug`
4. Commit with sign-off: `git commit -s -m "Short description"`
5. Open a pull request against `main` and fill in the checklist

Large changes (new modules, new permissions, architecture) need an issue and agreement **before** coding.

## Developer Certificate of Origin (DCO)

Every commit must carry a `Signed-off-by` line (added by `git commit -s`). By signing off you certify that you wrote the code, or otherwise have the right to submit it, under the project's Apache-2.0 license, as described at https://developercertificate.org.

## Security rules (PRs breaking these will be closed)

1. **No network access.** Android: never add `INTERNET`, `ACCESS_NETWORK_STATE` or similar. iOS: `RequestsOpenAccess` must stay `false`. CI enforces both.
2. **No runtime dependencies** beyond the Kotlin standard library and `:core`. Every library is attack surface. Test-only dependencies are fine.
3. **Secure randomness only.** All randomness goes through `ShuffleEngine`: `SecureRandom` on Android, `SystemRandomNumberGenerator` on iOS. No `kotlin.random`, `Math.random`, `java.util.Random()`, `arc4random_uniform` shortcuts or seeded generators outside tests.
4. **Never log, store, persist or transmit typed input.** No `Log` calls with digits, no clipboard, no analytics, no crash reporters.
5. **No side channels.** Every key must have identical size, position grid, haptics, sound and press feedback. Labels change instantly, with no animations.
6. **Keep screen-capture protection:** `FLAG_SECURE` on Android; hidden labels during capture on iOS.

## Code style

- Kotlin: official code style (`kotlin.code.style=official`)
- Swift: Swift API Design Guidelines; no third-party packages
- Every source file starts with `// SPDX-License-Identifier: Apache-2.0`
- Keep it simple and readable; security code should be easy to audit

## Code of conduct

All participation is governed by [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
