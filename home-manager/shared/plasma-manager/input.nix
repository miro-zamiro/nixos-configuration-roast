{ config, ... }:
{
  programs.plasma.input = {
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
    touchpads = [
      { # mango
        name = "AlpsPS/2 ALPS GlidePoint";
        vendorId = "0002";
        productId = "0008";
        disableWhileTyping = true;
        naturalScroll = true;
        tapToClick = true;
        pointerSpeed = 0;
        scrollSpeed = 0.3;
      }
      # cat /proc/bus/input/devices
      { # kaktus
        name = "VEN_04F3:00 04F3:3259 Touchpad";
        vendorId = "04f3";
        productId = "3259";
        disableWhileTyping = true;
        naturalScroll = true;
        tapToClick = true;
        pointerSpeed = 0;
        scrollSpeed = 0.3;
      }
      { # bonifacy
        name = "VEN_04F3:00 04F3:32EB Touchpad";
        vendorId = "04F3";
        productId = "32EB";
        disableWhileTyping = true;
        naturalScroll = true;
        tapToClick = true;
        pointerSpeed = 0;
        scrollSpeed = 0.3;
      }
    ];
  };
}
