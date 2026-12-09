{
  config,
  lib,
  pkgs,
  utils,
  ...
}:
let
  gamesDisk = config.disko.devices.disk.games;
  games = gamesDisk.content.partitions.games.content.subvolumes."/@games";
  gamesMount = "${utils.escapeSystemdPath games.mountpoint}.mount";
in
{
  imports = [
    ../../nixos/system.nix
    ./hardware.nix
  ];

  # storage
  services.btrfs.autoScrub.fileSystems = [ games.mountpoint ];

  systemd.services.games-ownership = {
    description = "Set owner of the mounted games subvolume";
    wantedBy = [ gamesMount ];
    requisite = [ gamesMount ];
    after = [ gamesMount ];
    serviceConfig.Type = "oneshot";
    script = ''
      cd -- ${lib.escapeShellArg games.mountpoint}
      root=$(${pkgs.util-linux}/bin/findmnt -rn -o FSROOT -t btrfs -S ${lib.escapeShellArg "${gamesDisk.device}-part1"} -M .)
      test "$root" = ${lib.escapeShellArg games.name}
      ${pkgs.coreutils}/bin/chown kirnik233899:users .
    '';
  };

  # hardware
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;

  hardware.i2c.enable = true;
  users.users.kirnik233899.extraGroups = [ "i2c" ];
  environment.systemPackages = [ pkgs.ddcutil ];

  # networking
  networking.hostName = "nixos";
  networking.networkmanager.dns = lib.mkForce "none";
  networking.networkmanager.settings.main.systemd-resolved = false;

  # state
  system.stateVersion = "26.05";
}
