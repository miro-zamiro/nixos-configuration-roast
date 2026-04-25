{ config, pkgs, lib, inputs, ... }:
{
  imports = [
    ./badgie.nix
    ./fynedesk.nix
    ./plasma.nix
  ];
  services = {
    xserver = {
      enable = true;
      desktopManager = {
        xfce = {
          enable = false;
          enableWaylandSession = true;
        };
        #gnome.enable = true;
        cinnamon.enable = false;
        mate.enable = false;
        cde.enable = false; # fails to build
        lxqt.enable = false;
        lumina.enable = false;
      };
    };
    desktopManager = {
      gnome.enable = false;
      cosmic = {
        enable = true;
        xwayland.enable = true;
      };
      pantheon.enable = false; # cannot create link
    };
    displayManager = {
      defaultSession = "plasma";
      sddm = {
        enable = true;
        wayland.enable = true;
      };
    };
  };
  programs = {
    sway.enable = true;
    miriway.enable = false;
    wayland.miracle-wm.enable = false;

    ssh.askPassword = lib.mkForce "${pkgs.kdePackages.ksshaskpass.out}/bin/ksshaskpass";
  };
  environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = lib.mkForce "${pkgs.gnome.nixos-gsettings-overrides.out}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
}
