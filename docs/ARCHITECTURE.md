# Chocolate Architecture

Chocolate is organized as a set of focused modules layered on top of a
Dopamine-derived base. Each module has a single responsibility and can be
built/tested independently where possible.

## Top-level layout

```
Chocolate/
├── Application/        # iOS app target (Dopamine-derived UI/Jailbreak flow)
├── BaseBin/            # Base binaries, injection, hooks, kernel helpers
├── Packages/           # Debian packages installed into the jailbreak
├── Standalone/         # Standalone (rootful-ish) variant
├── modules/            # Chocolate-specific modular components
│   ├── core/           # Shared core utilities and branding
│   ├── kernel/         # Kernel read/write primitives
│   │   ├── terminus/   # Terminus-derived ANE primitive (iOS 27)
│   │   └── momentarius/# momentarius-derived PPL bypass (A13)
│   ├── exploits/       # Exploit modules (kfd, DarkSword, Titan, ...)
│   └── research/       # Research notes, probes, analysis scripts
├── research/           # Compatibility and target research artifacts
├── docs/               # Project documentation
├── tools/              # Build/analysis helper scripts
└── .github/workflows/  # CI
```

## Module responsibilities

### `Application/`
Dopamine-derived application target. Contains the jailbreak UI, settings,
extensions and the orchestration of exploit + bootstrap installation. Rebranded
at the repository level as Chocolate; internal Xcode target names are retained
to preserve buildability.

### `BaseBin/`
Base binaries (`jbctl`, `jailbreakd`, injectors, hooks) and kernel helpers.
Includes vendored third-party libraries (ChOma, XPF, opainject, litehook,
libgrabkernel2, partial) under their original licenses.

### `Packages/`
Debian packages shipped into the jailbreak environment.

### `Standalone/`
Standalone build variant.

### `modules/kernel/terminus`
Terminus-derived Apple Neural Engine kernel read/write primitive for
iOS 27.0–27.2.1. Provides `krw_*` API. See
`research/terminus-integration.md`.

### `modules/kernel/momentarius`
momentarius-derived PPL bypass for A12/A13. Reuses the vendored
`Application/Dopamine/Exploits/momentarius` sources.

### `modules/exploits`
Existing exploit modules (kfd, DarkSword, ClearSword, Titan, multicast_bytecopy,
weightBufs, badRecovery, dmaFail). Each is isolated behind its own Info.plist
and compile flags.

### `modules/research`
Research-only code and probes that must never ship in release builds.

## Design principles

1. **Preserve upstream buildability** — do not rename Xcode targets or break
   pbxproj references without a migration plan.
2. **Isolate experiments** — new iOS 27 work lives under `modules/` and
   `research/`, not in the release app target, until validated.
3. **Attribution first** — every vendored component keeps its license and
   copyright notice.
4. **Honest compatibility** — no component is marked supported until validated
   on hardware.
