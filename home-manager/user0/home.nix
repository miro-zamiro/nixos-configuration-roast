{config, pkgs, pkgs-24-11, pkgs-stable, pkgs-unstable, inputs, ...}:

{
  imports = [
    ../shared/shared.nix
    ./systemd-services.nix
    ./plasma-manager/plasma-manager.nix
    ./hyprland/hyprland.nix
    ./syncthing/syncthing.nix
    ./fusuma/fusuma.nix
    ./cosmic/cosmic.nix
    ./sway/sway.nix
    ./development/development.nix
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    ./proton.nix
  ];

  home = {
    stateVersion = "24.11";
    username = "user0";
    homeDirectory = "/home/user0";
    packages = [
      pkgs-unstable.musescore
#      pkgs-unstable.muse-sounds-manager
      pkgs-24-11.frescobaldi

      pkgs-stable.gimp
      pkgs-stable.audacity

      pkgs-unstable.flameshot
      pkgs-unstable.eaglemode
      pkgs-unstable.zathura

      pkgs-unstable.youtube-tui

      pkgs-stable.libreoffice
      pkgs-stable.teams-for-linux

      pkgs-unstable.jellyfin-web
      pkgs-unstable.jellyfin-tui

      pkgs-stable.tagainijisho

      pkgs-unstable.yt-dlp
      pkgs-stable.ffmpeg

      #pkgs-unstable.asc - some strategic game?

      #pkgs-unstable.ventoy-full

      pkgs-stable.steam-devices-udev-rules

      #pkgs-stable.qbittorrent

      pkgs-stable.spotify

      pkgs-stable.makemkv
      pkgs-stable.handbrake

      pkgs-stable.krusader

      pkgs-stable.kdePackages.k3b

      # pkgs-stable.rustdesk

      pkgs-stable.slack

      pkgs-stable.arp-scan

      inputs.daikokuten.packages.${pkgs.system}.default
    ];
  };
  services.flatpak = {
    update = {
      onActivation = true;
      auto = {
        enable = true;
        onCalendar = "daily";
      };
    };
    packages = [
      #"com.spotify.Client"                          # Spotify
      "com.usebottles.bottles"                      # Bottles
      "com.discordapp.Discord"                      # Discord
      "de.haeckerfelix.Shortwave"                   # Shortwave
      "org.raspberrypi.rpi-imager"                  # Raspberry Pi imager
      "org.freac.freac"                             # Fre:ac
      "io.freetubeapp.FreeTube"                     # Youtube
      
      #"ch.bailu.gtk_meteo"                          # GTK Meteo
      #"com.jwestall.Forecast"                       # Forecast
      #"si.tano.Vremenar"                            # Vremenar - not verified
      #"dev.salaniLeo.forecast"                      # Forecast
      #"io.github.amit9838.mousam"                   # Mousam
      #"org.gnome.Weather"                           # Weather
      #"org.kde.kweather"                            # Weather - KDE
      #"io.github.archisman_panigrahi.typhoon"       # Typhoon
      #"com.gitlab.bitseater.meteo"                  # Meteo

      #"com.valvesoftware.Steam"                     # Steam
      #"com.valvesoftware.SteamLink"                 # Steam link
    ];
  };

  programs = {
    obs-studio = {
      enable = true;
    };
  };
}
