{ config, pkgs-stable, pkgs-unstable, cosmicLib, ... }:
{
  imports = [
    ./appearance.nix
    ./keyboard.nix
    ./programs.nix
    ./wallpaper.nix
  ];
  wayland.desktopManager.cosmic = {
    enable = true;
  };
}
