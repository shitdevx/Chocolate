# Supported Development Environment

Chocolate inherits the Dopamine build system. Builds are performed on macOS.

## Required host

- macOS (latest stable recommended; CI uses `macos-latest`)
- Xcode (latest stable; CI pins via `maxim-lobanov/setup-xcode`)
- Git with submodule support

## Toolchain

- THEOS (`https://github.com/theos/theos`) installed under `./theos`
- Procursus packages: `ldid`, `findutils`, `sed`, `coreutils`, `make`
- GNU Make (`brew install make`) — use `gmake`
- libarchive (`brew install libarchive`)
- trustcache (`https://github.com/CRKatri/trustcache`) built and installed to
  `/opt/procursus/bin/`
- OpenSSL (for trustcache build)

## SDKs

- iPhoneOS SDK (CI downloads `iPhoneOS16.5.sdk`; local installs may use a
  newer SDK). Note: targeting iOS 27 may require a newer SDK; this is an open
  item.

## Build commands

```sh
# from repository root
gmake -j$(sysctl -n hw.logicalcpu) NIGHTLY=1
```

Outputs:
- `Application/Dopamine.ipa` (app target name retained)
- `BaseBin/basebin.tar`

## Device testing

- A13 device on a supported iOS 27.0–27.2.1 build.
- SSH access to device for `update`/`update-basebin` Makefile targets.
- `DEVICE` environment variable set to `user@device-ip`.

## Environment variables

- `NIGHTLY=1` — include commit hash in build.
- `BUILD_STANDALONE=1` — build standalone variant.
- `DEVICE` — target device for deploy targets.

## Notes for iOS 27 research

- THEOS/SDK versions targeting iOS 27 are not yet pinned; expect breakage.
- Terminus requires Xcode 27-era toolchain per upstream ("Fix compilation
  with Xcode 27" commit in Dopamine).
