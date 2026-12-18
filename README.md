# Bassam Faraj (Founder & CExO)

Swift sources for the Phoenix Hovan founder toolkit: assistant actions, portfolio and
launch-packet builders, media pipeline settings, and document branding.

## What builds today

The Xcode project `Bassam Faraj (Founder & CExO).xcodeproj` has one target, a
**framework** named `Bassam Faraj (Founder & CExO)`, built by the shared scheme
**Phoenix Hovan**. It supports iOS, macOS, and visionOS 26.5.

The target compiles every Swift file inside the `Bassam Faraj (Founder & CExO)/`
folder (Xcode picks up new files there automatically). Two files are outside it on
purpose and are **not compiled**:

- `AppHosts/BassamSFarajJrApp.swift` is an app entry point (`@main`) and belongs in a
  future app target. It opens `PhoenixHovanRootView`, which is not defined yet.
- `SwiftBaseExample.swift` at the root is a second version of the class in the
  framework folder; keeping both would not compile.

There is no app target yet, so nothing installs or launches; the Fastfile's install
and launch lanes stop with an explanation.

## Build

In Xcode, open the project and build the **Phoenix Hovan** scheme. From the command
line:

```bash
xcodebuild build -project "Bassam Faraj (Founder & CExO).xcodeproj" -scheme "Phoenix Hovan" -destination "generic/platform=iOS Simulator" CODE_SIGNING_ALLOWED=NO
```

or with fastlane: `fastlane ios build_phoenix_hovan`.

CI (`.github/workflows/build.yml`) runs the same build on every pull request and push
to `main`. There are no automated tests yet.

## Security and secrets

See [SECURITY.md](SECURITY.md). Keep App Store Connect keys, `.env` files, and signing
material out of the repository; the Fastfile reads credentials from the environment.

## License

No license has been chosen. Until one is added, all rights are reserved by the owner.
