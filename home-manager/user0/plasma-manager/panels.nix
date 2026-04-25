{ config, lib, ... }:
{
  programs.plasma = {
    panels = [
      { # bottom panel
        location = "bottom";
        hiding = "none"; #none autohide
        floating = false;
        alignment = "center";
        lengthMode = "fill";
        height = 32;
        screen = 0;
        widgets = [
          {
            kickoff = {
              icon = "nix-snowflake";
            };
          }    
          {
            iconTasks = {
              launchers = [ # pin and look at ~/.config/plasma-org.kde.plasma.desktop-appletsrc
                "applications:systemsettings.desktop"              # settings
                "applications:org.kde.dolphin.desktop"             # Dolphin
#                "applications:org.kde.konsole.desktop"             # Konsole
                "applications:com.mitchellh.ghostty.desktop"       # Ghostty
                "applications:kitty.desktop"                       # Kitty
                "applications:com.vivaldi.Vivaldi.desktop"         # Vivaldi flatpak
                "applications:vivaldi-stable.desktop"              # Vivaldi
                "applications:brave-browser.desktop"               # Brave
#                "applications:app.zen_browser.zen.desktop"         # Zen
                "applications:virt-manager.desktop"                # Virt manager
                "applications:joplin.desktop"                      # Joplin notes
                "applications:org.signal.Signal.desktop"           # Signal
                "applications:org.kde.kdeconnect.sms.desktop"      # KDE connect SMS
                "applications:com.discordapp.Discord.desktop"      # Discord
#                "applications:teams-for-linux.desktop"             # Teams
#                "applications:com.spotify.Client.desktop"          # Spotify flatpak
                "applications:spotify.desktop"                     # Spotify nixpkgs
                "applications:codium.desktop"                      # Codium
                "applications:proton-mail.desktop"                 # Proton-mail
                "applications:proton-pass.desktop"                 # Proton-pass
                "applications:proton.vpn.app.gtk.desktop"          # Proton-VPN
#                "applications:org.musescore.MuseScore.desktop"     # Musescore
#                "applications:muse-sounds-manager.desktop"         # Muse Sounds Manager
#                "applications:org.frescobaldi.Frescobaldi.desktop" # Frescobaldi
#                "applications:audacity.desktop"                    # Audacity
#                "applications:tagainijisho.desktop"                # Tagaini Jisho
                "applications:writer.desktop"                      # LibreOffice: Writer
                "applications:calc.desktop"                        # LibreOffice: Calc
                "applications:impress.desktop"                     # LibreOffice: Impress
#                "applications:base.desktop"                        # LibreOffice: DB
#                "applications:com.valvesoftware.Steam.desktop"     # Steam flatpak
                "applications:steam.desktop"                       # Steam
                #"applications:com.valvesoftware.SteamLink.desktop" # Steam link
                "applications:org.kde.kdeconnect.app.desktop"      # KDE connect
                "applications:com.rustdesk.RustDesk.desktop"       # RustDesk flatpak
#                "applications:rustdesk.desktop"                    # RustDesk
                "applications:de.haeckerfelix.Shortwave.desktop"   # Shortwave radio
              ];
            };
          }
          "org.kde.plasma.marginseparator"
          "org.kde.plasma.pager"
          {
            systemTray = {
              items = {
                shown = [
                  "org.kde.plasma.printers"
                  "org.kde.plasma.battery"
                ];
              };
            };
          }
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
    ];
  };
}
