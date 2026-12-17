# Security Policy

## Reporting a vulnerability

**Please do not open a public issue for security problems.**

Report privately through GitHub: **Security → Report a vulnerability** on this repository
(https://github.com/danielgnanaselvam/anti-ai-keypad/security/advisories/new).

Please include:
- What the issue is and its impact (e.g. layout predictable, digit leaked through a side channel)
- Steps to reproduce, with device and Android version
- A proof of concept, if you have one

You will get an acknowledgement within 7 days. We aim to release a fix within 30 days for confirmed issues, and will credit you in the advisory unless you prefer otherwise.

## In scope

- Predictability of the shuffle or random number generation
- Any way to learn typed digits from position, timing, sound, haptics, animation or screen capture
- Input leaking through logs, storage, clipboard or IPC
- Any path to network access
- Build and supply-chain issues (wrapper, dependencies, CI)

## Out of scope

- Attacks requiring root, or malware already holding Accessibility permission (documented limitation)
- A camera that can see the screen digits directly (documented limitation)

## Supported versions

Only the latest release receives security fixes.
