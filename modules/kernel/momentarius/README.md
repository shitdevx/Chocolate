# momentarius module (momentarius-derived)

Source basis: https://github.com/staturnzz/momentarius (MIT).

A12/A13 PPL bypass. Full upstream source is vendored under this directory
(`src/momentarius.c`, `src/momentarius_a12.c`, `src/momentarius_a13.c`,
`src/utils.c`, `include/`). A Chocolate adapter is provided in
`include/chocolate_momentarius.h` / `src/chocolate_momentarius.m` that selects
the A12 or A13 code path by CPU family and delegates to upstream's full
`exploit_init()` / `exploit_deinit()`.

Compatibility of the momentarius PPL bypass with iOS 27 kernel layouts is
UNVERIFIED.

See `docs/IOS27_COMPATIBILITY.md`.
