# Session Handoff

## Current state (verification audit)

Audit of commit `100efc9` ("Implement Terminus and momentarius fully with iOS 27
support") plus the prior `e340734`. No exploit implementations or new exploit
functionality were modified during this audit.

### Verification performed

1. Git history / diff: 3 commits on `3.x` since baseline; last commit adds
   117 files (34,306 insertions). Working tree clean, one commit ahead of origin.
2. Submodules intact: `research/terminus` (e504be3) and `research/momentarius`
   (16bb127) present and at recorded SHAs; no detached/broken state.
3. Terminus source completeness: `modules/kernel/terminus/` is a full copy of
   the upstream project (sources/krw, sources/kaslr, third_party, resources,
   device_profiles, Xcode project). `include/terminus_krw.h` is byte-identical
   to upstream `krw.h`. Audit `modules/kernel/terminus/tests/audit_static.py`
   → PASS. All `krw_*` symbols referenced by the adapter resolve to
   implementations in `sources/krw/krw_api.m` (krw_init @189, krw_deinit @260,
   krw_is_ready @622, krw_info @632). Same for kaslr (kaslr_slide.c) and
   libgrabkernel2 (grabkernel.m).
4. Momentarius source completeness: `modules/kernel/momentarius/` contains
   `src/momentarius.c`, `_a12.c`, `_a13.c`, `utils.c`, `include/momentarius.h`,
   `utils.h`, Info.plist, license. Adapter externs `exploit_init`/`exploit_deinit`
   resolve to non-static definitions in `src/momentarius.c` (@105/@109).
   `momentarius_init` and `momentarius_deinit` are correctly `static` and only
   reached through the public wrappers.
5. Adapter interface match: `chocolate_terminus_init` calls `krw_init(logger)` with
   the upstream signature; `chocolate_terminus_deinit` calls `krw_deinit()`;
   `chocolate_momentarius_init` calls `exploit_init("default")`;
   `chocolate_momentarius_deinit` calls `exploit_deinit()`. No signature drift.
6. Teardown behavior: momentarius adapter delegates to real upstream teardown
   (restores `target_rw_pte`, frees `shc_data`/`ttbr1_load_data`/`hook_data`,
   zeroes `momentarius`, clears `gPrimitives.physwritebuf`). Terminus adapter
   delegates to `krw_deinit`. No remaining no-op stubs in adapters.
7. iOS 27 metadata: Terminus target matrix lists iPhone12,1/24B156,
   iPhone12,3/24B156, iPhone12,8/24A446 & /24B156. 24C65 excluded (upstream
   marks it `candidate`/`templates_validated: false`). `DOEnvironmentManager`
   reports `27.0 - 27.2.1`. momentarius Info.plist ranges extended to 27.2.1.
   libjailbreak `info.c`/`kernel.c` already contain iOS 27.0+ structural handling
   (SPTM frame type 41, VM map layouts). momentarius compatibility with iOS 27
   kernel layouts remains UNVERIFIED (no offsets derived).
8. Build/test: native build impossible on this Linux host (no xcrun/iOS SDK);
   `BaseBin` make fails at first step (`xcrun: not found`, unsupported `-arch`).
   No Xcode project build attempted. Terminus static audit PASS. No other test
   suites present in Chocolate itself.

### Verified
- Full upstream source presence and attribution (Terminus GPL-3.0 notice, credits
  to ecc521/Alfie CG; momentarius MIT license preserved).
- Adapter symbols resolve to real implementations.
- No stub/no-op remain in Chocolate adapters.
- iOS 27 device/build matrix matches upstream profiles; 24C65 correctly excluded.
- Terminus static audit passes on both `research/` and `modules/` copies.

### Unverified
- End-to-end compilation of any Chocolate target (no macOS/Xcode available).
- Whether Terminus or momentarius actually run on iOS 27 hardware (no validation
  performed by Chocolate; only upstream reports).
- momentarius iOS 27 kernel-layout compatibility (offsets unverified).
- Link-time resolution of `exploit_deinit`/`krw_*` in a real build (modules are
  not yet wired into any Xcode target).

### Broken / gaps
- Terminus is NOT compiled into any Chocolate target (`Application/Dopamine.xcodeproj`
  has zero references to terminus/krw sources); `modules/` are scaffolding only.
- momentarius is compiled only via the original
  `Application/Dopamine/Exploits/momentarius/` path; the `modules/` copy is
  scaffolding only.
- `modules/kernel/terminus` and `modules/kernel/momentarius` are duplicate copies
  of `research/` and `Application/...` sources; risk of drift.
- No hardware validation on A13 iOS 27 devices.

### Remaining work
1. Wire Terminus into an Xcode target (framework or static lib) including
   resources and header search paths; or keep research-only and document.
2. Reconcile duplicate source copies (module vs research vs Application) to a
   single source of truth.
3. Re-derive momentarius offsets for iOS 27 A13 kernels.
4. Hardware validation on owned A13 devices (iPhone12,1/12,3/12,8).
5. Implement slide-staged re-init handling in `chocolate_terminus_init` callers.
6. Add link-time guard for `exploit_deinit` in standalone adapter builds.

Continuation point: build integration and claim reconciliation, not new exploit
functionality. All changes remain non-operational (docs, CI, adapter robustness).
