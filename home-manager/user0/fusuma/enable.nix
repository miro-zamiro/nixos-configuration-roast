{ config, lib, osConfig, pkgs-unstable, ... }:

lib.mkIf (osConfig.networking.hostName == "mango") {
  services.fusuma.enable = lib.mkForce false;
}