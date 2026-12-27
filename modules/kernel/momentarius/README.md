# momentarius module (momentarius-derived)

Source basis: https://github.com/staturnzz/momentarius (MIT).

A12/A13 PPL bypass. Upstream source is vendored in
`Application/Dopamine/Exploits/momentarius/` (Dopamine-derived) and as a
submodule at `research/momentarius/`.

Integration status: **adapter implemented (research)**. A Chocolate adapter is
provided in `include/chocolate_momentarius.h` / `src/chocolate_momentarius.m`
that selects the A12 or A13 code path by CPU family. Compatibility of the
momentarius PPL bypass with iOS 27 kernel layouts is UNVERIFIED.

See `docs/IOS27_COMPATIBILITY.md`.
