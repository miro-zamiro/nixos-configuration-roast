{ config, lib, pkgs-unstable, ... }:
{
  imports = [ ./enable.nix ];
  services.fusuma = {
    enable = false;
    package = pkgs-unstable.fusuma;
    settings = {
      swipe = {
        "3" = {
          up.command = "xdotool key ctrl+alt+Down";
          down.command = "xdotool key ctrl+alt+Up";
        };
      };
      pinch = {
        "2" = {
          "in".command = "xdotool keydown ctrl click 4 keyup ctrl"; # zoom in
          "out".command = "xdotool keydown ctrl click 5 keyup ctrl"; # zoom out
        };
      };
      hold = {
        "4" = {
          command = "xdotool key super";
          interval = 0.05;
        };
      };
    };
  };
}