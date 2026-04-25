{ config, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./hostname.nix
    ./NVIDIA.nix
  ];
}