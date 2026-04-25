{ config, pkgs, lib, pkgs-25-05, pkgs-stable, pkgs-unstable, inputs, ... }:

{
  home.packages = [
    pkgs-stable.tea                 # gitea
    pkgs-stable.vimwiki-markdown    #

    pkgs-stable.nmap

    pkgs-stable.gh

    pkgs-stable.cloudflared
  ];
}
