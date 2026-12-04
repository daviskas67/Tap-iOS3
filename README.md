# Tap! — tiny arcade game for iOS 3

Tap! is a small one-screen reaction game for old iPhones and iPod touches. Tap the moving orange target as many times as possible in 30 seconds. It runs locally and does not use network access, sensors, accounts, or modern iOS APIs.

## Target

- Minimum iOS version: 3.0
- Build SDK: iPhoneOS 3.1.3
- Architectures: ARMv6 and ARMv7 (32-bit universal build)
- UI: UIKit, portrait orientation
- Memory management: manual reference counting (no ARC)
- Package: unsigned `.ipa`

The ARMv6 slice is intended for original iPhone / iPhone 3G-era hardware. The ARMv7 slice supports later 32-bit devices and newer iOS versions that retain 32-bit app support. The app does not run on 64-bit-only devices or iOS versions that dropped 32-bit app support.

## Build with GitHub Actions

The repository includes `.github/workflows/build-ipa.yml`. Push the project to `main` or `master`, then open **Actions → Build Tap! IPA**. The workflow also supports **Run workflow** from the Actions page.

The workflow:

1. Uses a macOS 15 runner with Xcode 16.4 selected. This deliberately uses a toolchain with the classic linker required for legacy 32-bit iOS binaries; Xcode 27 removed `ld-classic`.
2. Installs Theos and packaging tools.
3. Downloads the iPhoneOS 3.1.3 SDK from a pinned commit of a public Theos SDK mirror.
4. Builds and validates `Tap.ipa`, including the ARMv6/ARMv7 slices and the minimum OS version.
5. Uploads the unsigned IPA as the `Tap-iOS3-unsigned-IPA` Actions artifact for 30 days.

After the workflow completes, open its run and download the artifact from the **Artifacts** section.

## Build locally on macOS

Install Xcode, Theos, `ldid`, and `xz`, then put the SDK at:

`$THEOS/sdks/iPhoneOS3.1.3.sdk`

Run:

```sh
export THEOS="$HOME/theos"
sh ./build_ipa.sh
```

The output is `Tap.ipa`. The script checks the ZIP, app bundle, executable, `Info.plist`, minimum iOS version, and both requested CPU slices before reporting success.

## Project files

- `Tap/main.m` — UIApplication entry point
- `Tap/AppDelegate.*` — iOS 3 app lifecycle
- `Tap/GameViewController.*` — game UI, score, timer, and target movement
- `Tap/Info.plist` — app metadata and minimum iOS version
- `Tap/Icon.png` — 57×57 app icon
- `preview.html` — browser-playable version of the game loop
- `Makefile`, `control`, and `build_ipa.sh` — Theos build and IPA packaging
- `.github/workflows/build-ipa.yml` — automated IPA build

## Notes

The IPA is deliberately unsigned. Install it on a compatible jailbroken device using an IPA installer that supports that device's iOS version. The GitHub Actions build checks the archive and Mach-O architecture slices, but a successful compile is not the same as a physical-device launch test.
