{ config, pkgs-stable, pkgs-unstable, cosmicLib, ... }:
{
  wayland.desktopManager.cosmic.compositor = {
    xkb_config = {
      layout = "pl";
      model = "pc104";
      options = cosmicLib.cosmic.mkRON "optional" "terminate:ctrl_alt_bksp";
      repeat_delay = 600;
      repeat_rate = 25;
      rules = "";
      variant = "legacy";
    };
  };
}
