# Terminus module (Terminus-derived)

Source basis: https://github.com/Revealer-team/Terminus (GPL-3.0, with
exception for Dopamine-derived forks).

Terminus provides an Apple Neural Engine (ANE) kernel read/write primitive for
iOS 27.0–27.2.1 on specific A13 device/build pairs (e.g. iPhone12,1 24B156,
iPhone12,3 24B156, iPhone12,8 24B156, iPhone12,8 24A446).

Integration status: **not yet integrated**. The Terminus Xcode project, its
device profiles and bundled HWX carriers are kept as a reference under
`research/terminus/` (to be vendored). No Chocolate code currently calls
`krw_init`.

See `docs/IOS27_COMPATIBILITY.md`.
