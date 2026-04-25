{ config, inputs, pkgs, pkgs-stable, pkgs-unstable, pkgs-24-11, pkgs-25-05, lib, ...}:

{
#  imports = [ ./kde-packages.nix ];

  nixpkgs.config.allowUnfree = true;
  environment = {
    systemPackages =
      (with pkgs-stable; [
        vulnix
        vim
        ctop
        ftop
        atop
        htop
        btop
        gtop
        iftop
        powertop
        sl
        fastfetch
        gptfdisk
        usbutils
        exfatprogs
        tree
        lm_sensors
        killall
        stress
        s-tui
        stress-ng
        memtester
        ncdu
        nnn
        fff
        lshw
        pciutils
        nvtopPackages.intel
        unzip
        zfs
        vim-full
      ]) ++ [
      pkgs-stable.kdePackages.partitionmanager
      pkgs-stable.kdePackages.skanpage
      
      pkgs-stable.vlc
      pkgs-stable.findutils

      pkgs-stable.libreoffice
      pkgs-stable.jre8

      pkgs-stable.appimage-run

      pkgs-stable.vivaldi
      pkgs-stable.firefox
      pkgs-stable.brave

      inputs.py_screen_size.packages.${pkgs.system}.default
    ];
  };

  services = {
    flatpak = {
      enable = true;
#      remotes = [
 #       { name = "flathub"; location = "https://dl.flathub.org/repo/flathub.flatpakrepo"; }
  #      { name = "flathub-beta"; location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo"; }
   #   ];
      update = {
        onActivation = true;
        auto = {
          enable = true;
          onCalendar = "daily";
        };
      };
      packages = [
        "com.rustdesk.RustDesk"                     # RustDesk
        "com.github.tchx84.Flatseal"                # Flatseal
        "org.signal.Signal"                         # Signal
        # browsers:
        "com.vivaldi.Vivaldi"                       # Vivaldi
#        { appId = "com.vivaldi.Vivaldi"; origin = "flathub-beta";  }
/*
        "us.zoom.Zoom"                              # Zoom
        "org.audacityteam.Audacity"                 # Audacity
        "org.videolan.VLC"                          # VLC
        "net.nokyan.Resources"                      # Resources
        "org.asamk.SignalCli"                       # Signal cli
        "com.github.IsmaelMartinez.teams_for_linux" # Teams
        "org.gnome.Logs"                            # Logs
        #"com.nextcloud.desktopclient.nextcloud"     # Nextcloud desktop
        "com.play0ad.zeroad"                        # 0 A. D.
        "dev.tchx84.Gameeky"                        # Gameeky
*/
      ];
    };
  };
}
