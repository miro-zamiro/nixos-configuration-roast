{config, inputs, pkgs-24-11, pkgs-25-05, pkgs-stable, pkgs-unstable, ...}:

{
  imports = [
    ../shared/shared.nix
    ./syncthing/syncthing.nix
    ./plasma-manager/plasma-manager.nix
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
  ];

  home = {
    stateVersion = "24.11";
    username = "user1";
    homeDirectory = "/home/user1";
    packages = [
      pkgs-stable.thunderbird
      pkgs-stable.musescore
      pkgs-stable.teams-for-linux

      pkgs-stable.gimp
      pkgs-stable.mypaint
      pkgs-stable.krita

      pkgs-stable.protonvpn-gui
      pkgs-stable.protonmail-desktop
      pkgs-stable.proton-pass

      pkgs-stable.audacity

      pkgs-stable.yt-dlp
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
      "de.haeckerfelix.Shortwave"                 # Shortwave
      "com.ktechpit.whatsie"                      # What's up
      "com.spotify.Client"                        # Spotify
    ];
  };

  programs = {
    vscode = {
      enable = true;
      package = pkgs-stable.vscodium;
      profiles.default = {
        extensions = with pkgs-stable.vscode-extensions; [
          bbenoist.nix
          jnoortheen.nix-ide
        ];
        enableExtensionUpdateCheck = true;
        enableUpdateCheck = true;
      };
    };
  };
}

