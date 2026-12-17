## What does this change?

<!-- Short description. Link the issue: Fixes #123 -->

## Checklist

- [ ] Commits are signed off (`git commit -s`), see CONTRIBUTING.md
- [ ] `./gradlew test lint assembleDebug` passes locally
- [ ] No network permission, no new runtime dependency, no logging of typed input
- [ ] Randomness comes only from `SecureRandom` (via `ShuffleEngine`)
- [ ] Key size, haptics and sound remain identical for every key
- [ ] Tested on a real device or emulator (platform + OS version: ___ )
