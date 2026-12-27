# Terminus module (Terminus-derived)

Source basis: https://github.com/Revealer-team/Terminus (GPL-3.0, with
exception for Dopamine-derived forks).

Terminus provides an Apple Neural Engine (ANE) kernel read/write primitive for
iOS 27.0–27.2.1 on specific A13 device/build pairs (e.g. iPhone12,1 24B156,
iPhone12,3 24B156, iPhone12,8 24B156, iPhone12,8 24A446).

Integration status: **adapter implemented (research)**. The public `krw_*`
API is vendored as `include/terminus_krw.h` (mirroring
`research/terminus/sources/krw/krw.h`) and a Chocolate fail-closed adapter is
provided in `include/chocolate_terminus.h` / `src/chocolate_terminus.m`.

The adapter refuses to initialize on device/build pairs outside the supported
matrix (see `ChocolateTerminusSupportedTargets`). Hardware validation has not
been performed by Chocolate; upstream reports are the only evidence.

See `docs/IOS27_COMPATIBILITY.md`.
