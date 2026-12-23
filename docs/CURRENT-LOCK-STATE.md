# Current lock state and provenance

Authoritative source: `kUmutUK/nixos-hyprland-vfio` at
`6f653db733c3d5ee498b287e6f402ce8f2f38489`.

The current `nixos/flake.lock` at that commit records:

- CachyOS kernel flake: `xddxdd/nix-cachyos-kernel`
- Locked CachyOS kernel revision: `578f740f7a010b16e39d9d65ee238b027a17df41`
- Locked CachyOS kernel NAR hash: `sha256-9g4RHYpSFoUvbZpYFAPHGZjhkjk67ScandYE+58MiNQ=`
- The CachyOS node's `nixpkgs` input resolves to revision
  `60de194ac424df6c3e05d66179667dc3e57ce838`.

The copied historical `EAC-RT-BORE-LTO.md` contains an earlier dated
10 December 2026 lock snapshot (`b1a0c978...` and nested Nixpkgs
`76e5f030...`). Those values are historical documentation and are **not**
the current lock at the source commit above. Use `nix/eac-pins.json` for
the complete current hashes and package pins.

The EAC binary packages remain pinned to `7.3.7-2` in the source flake.
The current upstream metadata can differ from this deliberate tested pin;
the package hashes and detached CachyOS signatures must both be verified
before accepting an artifact.

The Epic EAC userspace service is a separate package. Its Nix expression
contains only the official download URL and a fixed-output hash; the
proprietary executable itself is not mirrored here.
