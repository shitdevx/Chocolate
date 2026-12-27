# Kernel modules

Low-level kernel access primitives used by Chocolate.

- `terminus/` — Terminus-derived ANE kernel r/w primitive (iOS 27.0–27.2.1).
  Full upstream source vendored under `terminus/` (sources, third_party,
  resources, device_profiles, xcodeproj). Chocolate adapter:
  `terminus/chocolate_terminus` wrapping the vendored `krw_*` API.
  Hardware validation pending.
- `momentarius/` — momentarius-derived PPL bypass (A12/A13). Full upstream
  source vendored under `momentarius/`. Chocolate adapter:
  `momentarius/chocolate_momentarius`. iOS 27 offsets unverified.

Both are research components. Neither is currently wired into the release app
target.
