# Source provenance

Extracted from `kUmutUK/nixos-hyprland-vfio` at commit
`6f653db733c3d5ee498b287e6f402ce8f2f38489`.

Copied without modification:

- `nixos/easyanticheat-eos-module.nix`
- `nixos/easyanticheat-eos-package.nix`
- `docs/EAC-RT-BORE-LTO.md`
- `LICENSE`

Refactored as focused, reusable expressions:

- `nix/eac-package-set.nix` — extracted from the EAC package set in
  `nixos/flake.nix` (source lines 71-131).
- `nix/eac-pins.json` — machine-readable values from `nixos/flake.nix`
  and `nixos/flake.lock`.

Current source lock: `nixos/flake.lock`, CachyOS input revision
`578f740f7a010b16e39d9d65ee238b027a17df41`.

The NixOS host flake and machine-specific configuration were not copied.
No kernel, systemd-boot, Epic vendor executable, certificate file, private
signing key, or host authorization state is stored in this repository.
