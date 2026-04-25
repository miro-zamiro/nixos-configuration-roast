{ config, pkgs, lib, pkgs-stable, pkgs-unstable, inputs, ... }:
{
  programs.kitty = {
    enable = true;
    package = pkgs-unstable.kitty;
    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = "no";
    };
    keybindings = {
      "ctrl+w" = "new_os_window";
      "ctrl+t" = "new_tab";
    };
    enableGitIntegration = true;
    shellIntegration.enableFishIntegration = true;
    extraConfig = "shell ${pkgs.zsh}/bin/zsh";
  };
}