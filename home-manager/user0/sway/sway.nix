{ config, pkgs,... }:
{
  wayland.windowManager.sway = {
    enable = true;
    config = {
      terminal = "${pkgs.ghostty}/bin/ghostty";
      bars = [
        {
          colors.activeWorkspace = {
            background = "#3dd425";
            border = "#c8d425";
            text = "#000000";
          };
        }
      ];
      output = {
        eDP-1 = {
          pos = "0 0";
        };
        HDMI-A-1 = {
          pos = "1366 0";
        };
      };
    };
  };
}
