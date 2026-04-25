{ config, pkgs-stable, ... }:
{
  services.desktopManager.plasma6.enable = true;
  #environment.systemPackages = [ pkgs-stable.kdePackages.plasma-desktop ];
  #nixpkgs.overlays = [ (self: super: { kdePackages = pkgs-stable.pkgs.kdePackages; } ) ];
}