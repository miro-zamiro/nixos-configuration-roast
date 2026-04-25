{ config, lib, ... }:
{
  imports = [
    ./panels.nix
  ];

  programs.plasma = {
    enable = false;
    
    input = {
      keyboard = {
        layouts = [
          {
            displayName = "pl";
            layout = "pl";
            variant = "legacy";
          }
        ];
        numlockOnStartup = "on";
      };
    };

    fonts = {
      general = {
        family = "Liberation Serif";
        pointSize = 11;
      };
    };
    
    kwin = {
      effects = {
        shakeCursor.enable = true;
        windowOpenClose.animation = "fade";
        cube.enable = true;
        desktopSwitching.animation = "slide";
      };
      nightLight = {
        enable = true;
        mode = "constant";
        temperature = {
          day = 5000;
          night = 5000;
        };
      };
    };

    workspace = {
      wallpaper = ./wallpaper/lisek.jpg;
      clickItemTo = "open";
      colorScheme = "BreezeDark";
    };

    session = {
      general.askForConfirmationOnLogout = true;
      sessionRestore.restoreOpenApplicationsOnLogin = "onLastLogout";
    };

    kscreenlocker = {
      autoLock = true;
      passwordRequiredDelay = 600;
      timeout = 10;
      appearance.wallpaper = ./wallpaper/rzekotka.jpg;
    };

    configFile."kdeglobals"."General"."AccentColor" = "121,0,91";
  };
}
