{ config, ... }:
{
  home.file.".bashrc".source = ./dotfiles/.bashrc;
}