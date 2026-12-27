# iOS 27 Compatibility Assessment (A13)

**Scope:** A13 devices, iOS 27.0 – 27.2.1.
**Date of assessment:** 2026-12-27.
**Status:** Research assessment only. No end-to-end jailbreak has been validated
on iOS 27 by the Chocolate project.

## Summary

- A **kernel read/write primitive** for iOS 27.0–27.2.1 on specific A13
  device/build pairs is available via the Terminus approach (ANE plane-ID
  parser bug). This is the only component in scope that directly targets iOS 27.
- The **Dopamine-derived base framework** currently supports iOS up to 26.0.1
  on A12/A13. It has **not** been ported to or validated on iOS 27.
- The **momentarius PPL bypass** targets A12/A13 but its compatibility with
  iOS 27 kernel layouts is **unverified**.
- A full rootless semi-untethered jailbreak on iOS 27 is **not** established
  by this repository at this time.

## Component-by-component

### 1. Kernel primitive — Terminus (ANE)

Source: `Revealer-team/Terminus` (vendored under `research/terminus`).

- Mechanism: Apple Neural Engine HWX parser trusted an attacker-controlled
  plane ID (property `0x581`), allowing out-of-bounds 32-bit reads/writes in
  temporary tables. Combined with a normal kernel copyout path to expose r/w.
- Affected: iOS 27.0 – 27.2.1. Fixed in iOS 27.3 beta 1 (`24C5037i`) by
  rejecting plane IDs above 3.
- A13 device/build pairs with runtime-validated or profiled support per
  upstream Terminus:
  - `iPhone12,1` (iPhone 11) — `24B156` (iOS 27.2.1) — profile present
  - `iPhone12,3` (iPhone 11 Pro) — `24B156` (iOS 27.2.1) — profile present
  - `iPhone12,8` (iPhone SE 2nd gen) — `24A446` (iOS 27.0.1) and `24B156`
    (iOS 27.2.1) — profile present

### Candidate builds (addresses derived, evidence pending)

The following builds have had their kernel addresses derived via
`target_profile.py` from the corresponding restore IPSW kernelcache.  Their
addresses are byte-identical to their sibling build, but the full evidence
fields (ANE plane geometry, scratch span, parser offsets) have NOT been derived,
`.hwx` templates have NOT been validated, and NO hardware validation has been
performed.  They are listed in `ChocolateTerminusTargetMatrix()` as candidates
only; `krw_init()` may fail at runtime on these builds.

| Device | Build | iOS | Sibling (verified) | Addresses match | Status |
| --- | --- | --- | --- | --- | --- |
| iPhone12,1 | 24A437 | 27.0 | 24A446 | Yes | candidate |
| iPhone12,1 | 24B119 | 27.2 | 24B156 | Yes | candidate |

Candidate profile files: `research/terminus/device_profiles/iphone12,1-24a437.json`,
`research/terminus/device_profiles/iphone12,1-24b119.json`.
- Caveats:
  - Support is tied to **exact device + build**, not iOS version alone.
  - Kernel addresses, ANE geometry, scratch/copyout layout differ between
    devices and builds; profiles are not portable.
  - Some targets require a compiler-created ANE carrier clone; model
    admission varies.
  - Chocolate has **not** re-validated these on hardware. Upstream reports
    five physical-device runs totalling 50,000 reads and 2,500
    write-and-restore cycles without operation/cleanup failure, but states these
    do not measure long-term reliability.

### 2. PPL bypass — momentarius

Source: `staturnzz/momentarius` (vendored in
`Application/Dopamine/Exploits/momentarius`).

- Targets A12/A13 via IOMobileFramebuffer/gfx path.
- Originally developed against earlier iOS; **compatibility with iOS 27 kernel
  layouts is unverified** by Chocolate. The A13 code path exists but offsets
  and kernel structures may have changed in iOS 27.
- No verification performed.

### 3. Base framework — Dopamine

Source: `opa334/Dopamine` (fork base).

- Supports iOS 15.0–17.3.1 (arm64e), 15.0–18.7.1, 26.0–26.0.1 (A12/A13).
- **Does not support iOS 27.** Porting requires: new kernel primitive
  integration (Terminus), updated offsets, bootstrap compatibility, and
  re-validation of all hooks.

### 4. KASLR slide recovery — Terminus

- Recovers slide from freed kernel-stack pages via a truncated LZFSE stream.
- Fixed in iOS 27.3; supported 27.0–27.2.1 builds remain in range.
- A fixed build fails closed after the trigger stops returning pages.

### 5. Bootstrap / packages

- Bootstrap download and package installation paths are inherited from Dopamine
  and target older iOS. Compatibility with iOS 27 package sets is unverified.

## Status categories (source availability vs. compilation vs. compatibility vs. hardware verification)

The following distinctions are made deliberately; they must not be conflated
in issues, PRs or release notes.

1. **Source availability** — upstream source is present in the repository.
   - Terminus: `research/terminus` submodule and a full mirror under
     `modules/kernel/terminus/` (sources, third_party, resources,
     device_profiles, xcodeproj). Status: available.
   - momentarius: `Application/Dopamine/Exploits/momentarius/` (vendored),
     `research/momentarius` submodule, and a full mirror under
     `modules/kernel/momentarius/`. Status: available.
   - Chocolate adapter modules: `modules/kernel/terminus/`,
     `modules/kernel/momentarius/`. Status: available (adapter + vendored
     upstream source).

2. **Compilation / build integration** — whether the component is actually
   compiled into a Chocolate artifact.
   - momentarius: compiled as the `momentarius.framework` target in
     `Application/Dopamine.xcodeproj` and embedded in the app. Status:
     integrated.
   - Terminus: NOT present in `Application/Dopamine.xcodeproj`; the
     `research/terminus` submodule and `modules/kernel/terminus/` are not
     compiled into any Chocolate target. Status: NOT integrated (source
     available only).
   - Chocolate adapter modules (`modules/`): NOT included in any Makefile or
     Xcode target; they are adapter scaffolding + vendored source. Status:
     NOT compiled.

3. **Compatibility claims** — whether the code is expected to work on a given
   iOS/device combination based on source and profiles.
   - Terminus profiles exist for the A13 pairs listed in section 1; the
     24C65 profile is marked `candidate` / `templates_validated: false` in
     upstream and is intentionally excluded from Chocolate's matrix.
   - momentarius compatibility with iOS 27 kernel layouts is UNVERIFIED.

4. **Hardware verification** — whether Chocolate has validated the component on
   physical hardware.
   - None. All hardware validation referenced is upstream's, not Chocolate's.
   - Chocolate has performed no end-to-end jailbreak on iOS 27.

## Known gaps (honest)

1. No end-to-end jailbreak demonstrated on iOS 27.
2. Terminus adapter is implemented under `modules/kernel/terminus/` but is not yet wired into Chocolate's app target.
3. PPL bypass offsets for iOS 27 not derived (momentarius adapter exists under `modules/kernel/momentarius/`).
4. Bootstrap/package compatibility not assessed.
5. All hardware validation is upstream's, not Chocolate's.

## Non-goals / safety

Chocolate is a research project. It does not provide instructions for attacking
devices the user does not own, and all testing should be performed on
researcher-owned hardware in a controlled environment.
