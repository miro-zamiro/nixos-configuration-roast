{ config, pkgs, ... }:
{
  systemd = {
    services = {
      nix-store-repair = {
        script = ''
          ${pkgs.nix}/bin/nix-store --verify --repair --check-contents
        '';
        serviceConfig = {
          Type = "oneshot";
          User = "root";
        };
      };
    };
    timers = {
      "nix-store-repair" = {
        wantedBy = [ "timers.target" ];
        timerConfig = {
          OnCalendar = "monthly";
          persistent = true;
          Unit = "nix-store-repair.service";
        };
      };
    };
    tmpfiles = {
      settings = {
        "nixos-directory-permissions"."/etc/nixos".d = {
          group = "nix";
          mode = "0775";
        };
      };
    };
  };
}
