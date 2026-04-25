{ config, ... }:
{
  programs.plasma = {
    panels = [
  #####################
  #       Bottom      #
  #####################

      {
        location = "bottom";
        hiding = "autohide";
        floating = true;
        alignment = "center";
        lengthMode = "fit";
        height = 48;
        screen = 0;
        widgets = [
          { kickoff.icon = "/etc/nixos/home-manager/user1/plasma-manager/frog.jpeg"; }
          {
            iconTasks = {
              launchers = [
                "applications:systemsettings.desktop"              # settings
                "applications:org.kde.dolphin.desktop"             # Dolphin
                "applications:org.kde.konsole.desktop"             # Konsole
                "applications:com.vivaldi.Vivaldi.desktop"         # Vivaldi
                "applications:thunderbird.desktop"                 # Thunderbird
                "applications:proton-mail.desktop"                 # Proton-mail
                "applications:proton-pass.desktop"                 # Proton-pass
                "applications:protonvpn-app.desktop"               # Proton-VPN
                "applications:org.signal.Signal.desktop"           # Signal
                "applications:teams-for-linux.desktop"             # Teams
                "applications:codium.desktop"                      # Codium
                "applications:com.spotify.Client.desktop"          # Spotify
                "applications:org.musescore.MuseScore.desktop"     # Musescore
                "applications:writer.desktop"                      # LibreOffice: Writer
                "applications:org.kde.kdeconnect.sms.desktop"      # KDE connect SMS
                "applications:com.rustdesk.RustDesk.desktop"       # RustDesk flatpak
#                "applications:rustdesk.desktop"                    # RustDesk
                "applications:joplin.desktop"                      # Joplin notes
              ];
            };
          }
          "org.kde.plasma.marginseparator"
          {
            digitalClock = {
              date = {
                format.custom = "dd.MM.yyyy";
                position = "belowTime";
              };
              time = {
                showSeconds = "always";
                format = "24h";
              };
              timeZone.selected = [ "Europe/Warsaw" ];
              font = {
                family = "Liberation Serif";
                size = 20;
                bold = true;
              };
            };
          }
          "org.kde.plasma.showdesktop"
        ];
      }
  #####################
  #        Left       #
  #####################
      {
        location = "left";
        hiding = "none";
        floating = false;
        alignment = "left";
        lengthMode = "fill";
        height = 40;
        screen = 0;
        widgets = [
          {
            kickoff = {
              icon = "/etc/nixos/home-manager/user1/plasma-manager/frog.jpeg";
            };
          }    
          {
            systemTray = {
              items = {
                shown = [
                ];
                configs = {
                  battery.showPercentage = false;
                };
              };
            };
          }
          {
            digitalClock = {
              time.format = "24h";
              date.enable = false;
              timeZone.selected = [ "Europe/Warsaw" ];
              font = {
                family = "Liberation Serif";
                size = 20;
                bold = true;
              };
            };
          }
        ];
      }
  #####################
  #       Right       #
  #####################
      {
        location = "right";
        hiding = "autohide";
        floating = true;
        alignment = "center";
        lengthMode = "fit";
        height = 48;
        screen = 0;
        widgets = [
          {
            digitalClock = {
              time.format = "24h";
              date.enable = false;
              timeZone.selected = [ "Europe/Warsaw" ];
              font = {
                family = "Liberation Serif";
                size = 20;
                bold = true;
              };
            };
          }
          {
            iconTasks = {
              launchers = [
                "applications:gimp.desktop"          # Gimp
                "applications:org.kde.krita.desktop" # Krita
                "applications:mypaint.desktop"       # MyPaint
              ];
            };
          }
        ];
      }
    ];
  };
}