# Chocolate

**Chocolate** is an open-source iOS research project targeting **A13** devices on
**iOS 27.0 – 27.2.1**.

It is a research-oriented fork/derivative of
[Dopamine](https://github.com/opa334/Dopamine) (opa334), integrating and
studying reusable components from:

- [opa334/Dopamine](https://github.com/opa334/Dopamine) — rootless semi-untethered jailbreak framework (MIT)
- [staturnzz/momentarius](https://github.com/staturnzz/momentarius) — A12/A13 PPL bypass (MIT)
- [Revealer-team/Terminus](https://github.com/Revealer-team/Terminus) — Apple Neural Engine kernel read/write primitive for iOS 27.0–27.2.1 (GPL-3.0, with exception for Dopamine-derived forks)

> Chocolate is a research project. It does **not** claim a complete, working
> jailbreak on iOS 27 at this time. See
> [`docs/IOS27_COMPATIBILITY.md`](docs/IOS27_COMPATIBILITY.md) for the honest
> compatibility assessment.

## Target scope

| Item | Value |
| --- | --- |
| Devices | A13 (`iPhone12,1`, `iPhone12,3`, `iPhone12,8` and equivalents) |
| Firmware | iOS 27.0 – 27.2.1 (builds `24A446` … `24B156` range; exact build required) |
| Architectures | arm64 / arm64e as applicable |

## Status

Early scaffolding. Kernel primitive support for iOS 27 on A13 is provided by
the Terminus-derived `modules/kernel/terminus` component (ANE-based). The
Dopamine-derived base framework currently supports up to iOS 26.0.1 on
A12/A13; porting to iOS 27 is in progress and unverified.

## Repository layout

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## Building

See [`docs/DEVELOPMENT_ENVIRONMENT.md`](docs/DEVELOPMENT_ENVIRONMENT.md). Builds
require macOS with Xcode, THEOS and Procursus; the GitHub Actions workflow
performs automated builds on `macos-latest`.

## Licensing

Chocolate retains the MIT license of its Dopamine-derived base. Components
derived from Terminus are governed by GPL-3.0 with the upstream exception for
Dopamine-derived forks. See [`THIRD_PARTY_LICENSES.md`](THIRD_PARTY_LICENSES.md)
and [`docs/UPSTREAM_ATTRIBUTION.md`](docs/UPSTREAM_ATTRIBUTION.md).

## Upstream attribution

Chocolate would not exist without the work of opa334, staturnzz/Clarity, and
the Terminus team. All upstream copyright notices are preserved.
