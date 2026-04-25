{ config, cosmicLib, ... }:
{
  wayland.desktopManager.cosmic.appearance = {
    theme.dark = {
      active_hint = 1;
      accent = cosmicLib.cosmic.mkRON "optional" { #rgb(253, 0, 228)
        red = 0.992157;
        green = 0;
        blue = 0.894118;
      };
      bg_color = cosmicLib.cosmic.mkRON "optional" { #rgb(55, 42, 43)
        alpha = 1;
        red = 0.215686;
        green = 0.164706;
        blue = 0.168627;
      };
      gaps = cosmicLib.cosmic.mkRON "tuple" [
        2
        4
      ];
    };
  };
  programs.tasks.settings.app_theme = cosmicLib.cosmic.mkRON "enum" "Dark";
}