{ config, lib, pkgs, ... }:
{
  imports = [
    ./panels.nix
    ./wallpaper/wallpaper.nix
  ];

  programs.plasma = {
    enable = true;

    fonts = {
      general = {
        family = "Liberation Serif";
        pointSize = 11;
      };
    };
    
    kwin = {
      virtualDesktops = {
        number = 3;
        rows = 1;
        names = [ "1" "2" "3" ];
      };
      effects = {
        fallApart.enable = false;
        dimInactive.enable = false;
        shakeCursor.enable = true;
        minimization = {
          animation = "magiclamp"; # "squash" "off"
          duration = 500;
        };
        windowOpenClose.animation = "fade";
        wobblyWindows.enable = true;
        cube.enable = false;
        desktopSwitching.animation = "slide";
        snapHelper.enable = false;
      };
      nightLight = {
        enable = true;
        mode = "constant";
        temperature = {
          day = 5000;
          night = 5000;
        };
      };

      scripts.polonium = {
        enable = false;
        settings = {
          borderVisibility = "borderAll";
          layout = {
            engine = "binaryTree";
            rotate = true;
            insertionPoint = "activeWindow";
          };
        };
      };
    };

    workspace = {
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
      appearance.wallpaper = ./wallpaper/Lexus-LS400.jpg;
    };

    configFile."kdeglobals"."General"."AccentColor" = "61,212,37";
  };

  programs = {
    konsole = {
      enable = true;
      extraConfig = {};
      defaultProfile = "kaz";
      profiles = {
        "kaz" = {
          font = {
            name = "Hack";
            size = 8;
          };
        };
      };
    };
  };
}