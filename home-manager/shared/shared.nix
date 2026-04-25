{ config, inputs, ... }:
{
  imports = [
    ./plasma-manager/plasma-manager.nix
    ./packages.nix
  ];
}