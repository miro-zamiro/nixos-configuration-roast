{config, pkgs, pkgs-24-11, pkgs-stable, pkgs-unstable, inputs, ...}:

{
  home.packages = [
      pkgs-unstable.protonmail-desktop
      pkgs-unstable.protonmail-bridge-gui
      pkgs-unstable.protonmail-export

      pkgs-unstable.proton-pass

      pkgs-unstable.proton-vpn
      pkgs-unstable.proton-authenticator
    ];
}
