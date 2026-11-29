{ config, ... }:
let
  inherit (config.acme.core) username;
  subvol = name: {
    device = "/dev/disk/by-label/valhalla";
    fsType = "btrfs";
    options = [
      "subvol=${name}"
      "compress=zstd:1"
      "noatime"
    ];
  };
in
{
  fileSystems = {
    "/" = subvol "@root";
    "/nix" = subvol "@nix";
    "/home" = subvol "@home";
    "/home/${username}/.local/share/Steam" = subvol "@steam";
    "/persist" = subvol "@persist" // {
      neededForBoot = true;
    };
    "/var/log" = subvol "@log";
    "/boot" = {
      device = "/dev/disk/by-label/VALBOOT";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };
    "/media/games" = {
      device = "/dev/disk/by-uuid/9b2fe55b-3428-49f8-b44c-bfd1abe0185e";
      fsType = "btrfs";
      options = [
        "subvol=games"
        "compress=zstd:1"
        "nofail"
      ];
    };
  };

  swapDevices = [ { device = "/dev/disk/by-label/valhalla-swap"; } ];

  services.btrfs.autoScrub.enable = true;
}
