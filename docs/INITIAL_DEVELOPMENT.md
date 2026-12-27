# Initial Development Plan

## Phase 0 — Scaffolding (this commit)

- Fork Dopamine to `shitdevx/Chocolate`.
- Rebrand repository identity to Chocolate.
- Add modular directory structure (`modules/`, `research/`, `docs/`).
- Add upstream attribution and third-party license documentation.
- Add iOS 27 compatibility assessment (honest, unverified where applicable).
- Add development environment documentation.
- Add GitHub Actions workflows (build + code quality).

## Phase 1 — Terminus integration (research)

- Vendor Terminus as submodule (done).
- Study `krw_*` API and device profiles.
- Create Chocolate adapter in `modules/kernel/terminus/` that selects the
  correct profile for the running device/build and fails closed on unknown
  combinations. **Done (research adapter).**
- Add a research-only probe app target (not in release build) to validate
  reads/writes on owned hardware.

## Phase 2 — PPL bypass port

- Re-derive momentarius offsets for iOS 27 A13 kernels. **Adapter implemented; offsets unverified.**
- Validate on hardware; document results honestly.

## Phase 3 — Base framework port

- Integrate Terminus primitive into Dopamine's jailbreak flow behind a
  target selector. **Adapter ready; wiring pending.**
- Update bootstrap/package paths for iOS 27.
- Re-validate hooks and snapshot redirection.

## Phase 4 — Hardening and release

- Long-running reliability testing (reads/writes, restore paths).
- Cleanup/deinit verification.
- Documentation of supported device/build matrix.

## Non-goals

- No claims of support without hardware validation.
- No inclusion of research-only probes in release builds.
