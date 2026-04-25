{ config, pkgs, ... }:
  let
    nixos-update = import ./nixos-update.nix { inherit pkgs; };
    plasma-manager = import ./plasma-manager.nix { inherit pkgs; };
  in
{
  environment.systemPackages = [
#    nixos-update
    plasma-manager
  ];
}