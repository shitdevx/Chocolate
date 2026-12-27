# Upstream Attribution

Chocolate is derived from and depends on the following projects. All upstream
copyright notices and licenses are preserved.

## Dopamine

- Repository: https://github.com/opa334/Dopamine
- Author: Lars Fröder (opa334)
- License: MIT
- Role: Fork base — rootless semi-untethered jailbreak framework, base binaries,
  packages, build system.

## momentarius

- Repository: https://github.com/staturnzz/momentarius
- Authors: staturnz and Clarity (TheRealClarity)
- License: MIT
- Role: A12/A13 PPL bypass. Vendored in
  `Application/Dopamine/Exploits/momentarius/`.

## Terminus

- Repository: https://github.com/Revealer-team/Terminus
- Authors: Revealer team (0xjohnny, ecc521, forcequit, htrowii, weezerOSINT)
- License: GPL-3.0, with exception for Dopamine and open-source MIT-licensed
  forks derived from Dopamine.
- Role: Apple Neural Engine kernel read/write primitive for iOS 27.0–27.2.1.
  Vendored as submodule under `research/terminus/`.

## Vendored third-party libraries (via Dopamine)

- ChOma (opa334) — MIT
- XPF (opa334) — see upstream
- opainject (opa334) — see upstream
- litehook (opa334) — see upstream
- libgrabkernel2 (Alfie CG) — MIT
- partial (Dhinak G) — MIT
- libkrw (Siguza) — see upstream

## Additional Terminus credits

- libgrabkernel2 by Alfie CG for exact-build kernelcache downloading.
- darksword-kexploit-fun by wh1te4ever.
- Zword by sai2fast/weezerOSINT.

Chocolate does not claim authorship of any of the above. Modifications by the
Chocolate project are documented in the commit history.
