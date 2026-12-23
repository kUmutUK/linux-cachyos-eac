# Linux CachyOS EAC integration

This repository preserves the EAC-related NixOS integration extracted from
[`kUmutUK/nixos-hyprland-vfio`](https://github.com/kUmutUK/nixos-hyprland-vfio).

## Two distinct components

1. **CachyOS EAC-signed kernel path** — the official prebuilt
   `linux-cachyos-eac` kernel and matching CachyOS-signed systemd-boot are
   fetched from pinned upstream packages. The kernel is not rebuilt or
   re-signed locally. The daily RT-Bore-LTO/SCX kernel remains a separate
   default boot path.
2. **Epic EAC Linux v2 userspace service** — the NixOS module in
   `nixos/easyanticheat-eos-module.nix` installs a socket-activated service.
   Its proprietary executable is fetched from Epic during a Nix build; no
   vendor executable is committed here.

These components are related but are not interchangeable. A valid package
signature does not by itself prove Epic's well-known-key acceptance or
successful game compatibility on another host.

## Pinned artifacts

The current NixOS source lock at commit
`6f653db733c3d5ee498b287e6f402ce8f2f38489` pins CachyOS source revision
`578f740f7a010b16e39d9d65ee238b027a17df41`. The tested EAC kernel and
headers remain pinned to `7.3.7-2`; package digests and the CachyOS signing
fingerprint are recorded in [`nix/eac-pins.json`](nix/eac-pins.json).

**Lock-state note:** the historical source document contains an earlier
10 December 2026 lock snapshot. For the exact current CachyOS source revision,
use `nix/eac-pins.json` and [`docs/CURRENT-LOCK-STATE.md`](docs/CURRENT-LOCK-STATE.md).

## Layout

- `docs/EAC-RT-BORE-LTO.md`: original EAC integration documentation copied
  from the NixOS source repository.
- `docs/CURRENT-LOCK-STATE.md`: current lock correction and provenance.
- `nix/eac-package-set.nix`: isolated EAC package-set function extracted
  from the NixOS flake.
- `nixos/easyanticheat-eos-module.nix` and
  `nixos/easyanticheat-eos-package.nix`: Epic EAC userspace service module
  and package definition.
- `nix/eac-pins.json`: machine-readable package and source pins.

## Security

Never commit private signing keys, Secure Boot keys, user authorization
state, or downloaded vendor binaries. The public CA certificate is an
upstream package output and is fetched by Nix; it is not a private key.
Host-specific firmware enrollment and bootloader state remain the
administrator's responsibility.

## License

MIT for the NixOS-derived project files in this repository; see [LICENSE](LICENSE).
