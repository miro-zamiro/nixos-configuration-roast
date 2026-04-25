{ config, pkgs-stable, ... }:
{
  programs.zsh = {
    enable = true;
    package = pkgs-stable.zsh;
  };
  home.file.".zshrc".source = ./dotfiles/.zshrc;
}