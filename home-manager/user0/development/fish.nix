{ config, pkgs, lib, pkgs-25-05, pkgs-stable, pkgs-unstable, inputs, ... }:

{
  programs.fish = {
    enable = true;
    package = pkgs-stable.fish;
    shellInit = "starship init fish | source";
    shellAliases = {
      update = "sudo nixos-rebuild switch --verbose --show-trace";
      update-fast = "sudo nixos-rebuild switch --verbose --show-trace --no-reexec";
    /*  flake-update = "
        cd /etc/nixos &&
        git switch main &&
        git pull &&
        sudo nix flake update --flake /etc/nixos &&
        git add . &&
        git commit -m \"updating flake.lock\"
        && git push
      "; #*/
      nixos = "cd ~/Documents/Git/nixos-configuration";
      ll = "ls -lh";
      lla = "ls -lah";
      la = "ls -ah";
      flake-git = "git add . && git commit \"updating flake.lock\"";
      clean = "sudo nix-collect-garbage --delete-older-than 30d";
      repair = "sudo nix-store --verify --repair --check-contents --verbose";
    };
  };
}