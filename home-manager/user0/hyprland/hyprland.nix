{ config, lib, pkgs, pkgs-24-11, pkgs-unstable, osConfig, ... }:
{
  home.packages = [
    pkgs-unstable.waybar
    pkgs-unstable.wofi
  ];
  programs.kitty.enable = true;

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    settings = {
      exec-once = [
        "waybar"
      ];
      lib.mkMerge = [
        (lib.mkIf (osConfig.networking.hostName == "mango") {
          monitor = [
            "eDP-1, 1366x768@60, 0x0, 1"
            "HDMI-A-1, 1920x1080@100, 1366x0, 1"
          ];
        })
        (lib.mkIf (osConfig.networking.hostName == "kaktus") {
          monitor = "eDP-1, 1920x1080@120, 0x0, 1";
        })
      ];

      # keybindings:
      "$mod" = "SUPER";
      bindr = [
        "$mod, SUPER_L, exec, wofi --show run"
        "$mod, K, exec, kitty"
        "$mod, E, exec, hyprctl dispatch exit"
        "$mod, V, exec, com.vivaldi.Vivaldi --password-store=kwallet6"
        "$mod, F, exec, one.ablaze.floorp"
        "$mod, H, exec, systemctl hibernate"
        "$mod, C, exec, closewindow"
      ];
      input = {
        natural_scroll = "true";
        touchpad.natural_scroll = "true";
      };
    };
  };
  services.hyprpaper = {
    enable = false;
    settings = {
      # wallpaper:
      "$wallpaper" = "~/.config/home-manager/hyprland/wallpaper/nausicaa.jpg";
      preload = "$wallpaper";
      wallpaper = ", $wallpaper"; 
    };   
  };
}
