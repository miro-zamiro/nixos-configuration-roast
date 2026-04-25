{ config, pkgs-stable, ... }:
{
  programs = {
    cosmic-applibrary = {
      enable = true;
      package = pkgs-stable.cosmic-applibrary;
    };
    cosmic-edit.package = pkgs-stable.cosmic-edit;
    cosmic-ext-calculator.package = pkgs-stable.cosmic-ext-calculator;
    cosmic-ext-ctl.package = pkgs-stable.cosmic-ext-ctl;
    cosmic-ext-tweaks.package = pkgs-stable.cosmic-ext-tweaks;
    cosmic-files.package = pkgs-stable.cosmic-files;
    cosmic-player.package = pkgs-stable.cosmic-player;
    cosmic-store.package = pkgs-stable.cosmic-store;
    cosmic-term.package = pkgs-stable.cosmic-term;
    forecast.package = pkgs-stable.forecast;
    tasks.package = pkgs-stable.tasks;
  };
}