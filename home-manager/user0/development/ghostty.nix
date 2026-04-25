{ config, pkgs, pkgs-stable, ... }:
{
  programs.ghostty = {
    enable = true;
    package = pkgs-stable.ghostty;
    installVimSyntax = true;
    settings = {
      command = "${pkgs.fish}/bin/fish";
      #theme = "catppuccin-mocha";
      font-size = 10;
      confirm-close-surface = false;
      keybind = [
        "ctrl+l=clear_screen"
        "ctrl+w=new_window"
        "ctrl+t=new_tab"
      ];
      shell-integration-features = "ssh-terminfo";
    };
  };
}
