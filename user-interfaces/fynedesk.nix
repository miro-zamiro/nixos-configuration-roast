{ config, inputs, pkgs, ... }:
{
  environment.systemPackages = [ inputs.fynedesk.packages.${pkgs.system}.default ];
}