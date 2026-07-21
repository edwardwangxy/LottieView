# Swift 6 major migration

- Requires Swift tools 6.0, Swift 6 language mode, iOS 13, and macOS 10.15.
- `LottieView` and its configuration modifiers are main-actor isolated because they own UIKit/Lottie view state.
- Existing initializer and modifier spellings remain available; callers crossing an isolation boundary must hop to `MainActor`.
- Treat the actor/compiler contract as a major release. Dual-Xcode Debug tests and Release builds must pass before tagging.

## Release status

- Swift 6 migration release: `2.0.0`.
- Pre-tag manifest parsing passed with Xcode 16.4 and Xcode 26.0.1 on 2026-07-21.
