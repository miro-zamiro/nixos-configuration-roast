{ config, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./hostname.nix
    ./zfs.nix
  ];
}
