{ config, lib, osConfig, ... }:
{
  programs.plasma.workspace = lib.mkMerge [
    (lib.mkIf (osConfig.networking.hostName == "mango") {
      wallpaperSlideShow = {
        path = ./pictures/Ghibli;
        interval = 3600; # seconds
      };
      wallpaperBackground.blur = true;
      wallpaperFillMode = "preserveAspectFit";
    })
    (lib.mkIf (osConfig.networking.hostName == "filemon") {
      wallpaperSlideShow = {
        path = ./pictures/Ghibli;
        interval = 3600; # seconds
      };
      wallpaperBackground.blur = true;
      wallpaperFillMode = "preserveAspectFit";
    })
    (lib.mkIf (osConfig.networking.hostName == "horsie") {
      wallpaper = ./pictures/Lexus-LS400.jpg;
      wallpaperBackground.blur = true;
      wallpaperFillMode = "preserveAspectFit";
    })
    (lib.mkIf (osConfig.networking.hostName == "kaktus") {
      wallpaperSlideShow = {
        path = ./pictures/malwa;
        interval = 3600; # seconds
      };
      wallpaperBackground.blur = true;
      wallpaperFillMode = "preserveAspectFit";
    })
  ];
}
