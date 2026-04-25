{ config, pkgs-stable, ... }:
{
  home.file.".vimrc".source = ./dotfiles/.vimrc;

  programs.vim = {
    enable = true;
    packageConfigurable = pkgs-stable.vim-full;
    plugins = with pkgs-stable.vimPlugins; [
      vimwiki
    ];
    defaultEditor = true;
  };
}