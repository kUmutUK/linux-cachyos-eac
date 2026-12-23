# EAC package-set extraction from nixos/flake.nix at 6f653db733c3d5ee498b287e6f402ce8f2f38489.
# Inputs:
#   cachyosKernel: pinned xddxdd/nix-cachyos-kernel flake
#   cachyosPkgs: package set imported from the kernel flake's locked Nixpkgs
#   system: target system, normally x86_64-linux
{ cachyosKernel, cachyosPkgs, system }:

let
  cachyosEacVersion = "7.3.7-2";
  cachyosEacKernelHash =
    "sha256-F0tSYYjsobYz0JxiVoXHLpS7inQElZCSAFJGyK2CUT8=";
  cachyosEacHeadersHash =
    "sha256-KTaJTo9D6PPK6Am0BeDYnh1IfO2i34+rwHSuJUw6U4I=";
  cachyosEacUpstreamRepo = "https://mirror.cachyos.org/repo/x86_64/cachyos/";
  cachyosEacMirrorRepo = "https://cdn77.cachyos.org/repo/x86_64/cachyos/";
  cachyosEacArchiveRepo = "https://archive.cachyos.org/archive/cachyos/";

  cachyosEacLib = cachyosPkgs.lib // {
    importJSON =
      path:
      let
        sourceVersions = cachyosPkgs.lib.importJSON path;
      in
      if builtins.toString path == "${cachyosKernel}/eac/version.json" then
        sourceVersions
        // {
          "linux-cachyos-eac" = sourceVersions."linux-cachyos-eac" // {
            version = cachyosEacVersion;
            url = "${cachyosEacArchiveRepo}linux-cachyos-eac-${cachyosEacVersion}-x86_64.pkg.tar.zst";
            hash = cachyosEacKernelHash;
          };
          "linux-cachyos-eac-headers" = sourceVersions."linux-cachyos-eac-headers" // {
            version = cachyosEacVersion;
            url = "${cachyosEacArchiveRepo}linux-cachyos-eac-headers-${cachyosEacVersion}-x86_64.pkg.tar.zst";
            hash = cachyosEacHeadersHash;
          };
        }
      else
        sourceVersions;
  };

  cachyosEacPackages = cachyosPkgs.callPackage "${cachyosKernel}/eac/default.nix" {
    lib = cachyosEacLib;
    fetchurl =
      args:
      let
        mapCachyosEacUrl =
          url:
          if cachyosPkgs.lib.hasPrefix cachyosEacUpstreamRepo url then
            cachyosEacMirrorRepo + (cachyosPkgs.lib.removePrefix cachyosEacUpstreamRepo url)
          else
            url;
        mirroredArgs =
          if args ? urls then
            args // { urls = map mapCachyosEacUrl args.urls; }
          else if args ? url then
            args // { url = mapCachyosEacUrl args.url; }
          else
            args;
      in
      cachyosPkgs.fetchurl mirroredArgs;
  };
in
{
  kernelPackages = cachyosEacPackages.linuxPackages-cachyos-eac;
  signedBootloader = cachyosEacPackages.systemd-boot-cachyos-signed;
  signingKey = cachyosEacPackages.cachyos-eac-signing-key;

  inherit
    cachyosEacVersion
    cachyosEacKernelHash
    cachyosEacHeadersHash
    cachyosEacArchiveRepo
    ;
}
