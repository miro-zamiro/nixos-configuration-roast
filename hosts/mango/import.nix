{ config, ... }:
{
  imports = [
    ./zfs.nix
    ./hardware-configuration.nix
    ./hostname.nix
    #./no-sleep-conf.nix
    ./zram.nix
  ];
  networking.hostId = "5bcacb5c";
}
