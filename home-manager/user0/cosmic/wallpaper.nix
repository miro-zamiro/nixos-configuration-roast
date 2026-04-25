{ config, cosmicLib, ... }:
{
  wayland.desktopManager.cosmic.wallpapers = [
    {
      filter_by_theme = true;
      filter_method = cosmicLib.cosmic.mkRON "enum" "Lanczos";
      output = "all";
      rotation_frequency = 600;
      sampling_method = cosmicLib.cosmic.mkRON "enum" "Alphanumeric";
      scaling_mode = cosmicLib.cosmic.mkRON "enum" {
        value = [
          (cosmicLib.cosmic.mkRON "tuple" [
            0.5
            1.0
            (cosmicLib.cosmic.mkRON "raw" "0.345354352")
          ])
        ];
        variant = "Fit";
      };
      source = cosmicLib.cosmic.mkRON "enum" {
        value = [ ./wallpaper/cosmos.jpg ];
        variant = "Path";
      };
    }
  ];
}
