# Kernel modules

Low-level kernel access primitives used by Chocolate.

- `terminus/` — Terminus-derived ANE kernel r/w primitive (iOS 27.0–27.2.1).
  Adapter implemented under `terminus/` (`chocolate_terminus`); hardware
  validation pending.
- `momentarius/` — momentarius-derived PPL bypass (A12/A13). Adapter
  implemented under `momentarius/` (`chocolate_momentarius`); iOS 27 offsets
  unverified.

Both are research components. Neither is currently wired into the release app
target.
