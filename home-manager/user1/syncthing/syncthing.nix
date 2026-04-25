{ config, lib, osConfig, pkgs, ... }:
# nix-shell -p syncthing --run "syncthing generate --config <name_of_a_node>/"
let
  devs = {
    "mango_user1" = { id = "***"; };
    "kaktus_user1" = { id = "***"; };

    "bonifacy_user1" = { id = "T***"; };
    "vaio_user1" = { id = "***"; };

    "Aurora" = { id = "***"; };

    "mango_user0" = { id = "V***X"; };
  };
  b = [ "bonifacy_user1" ];
  k = [ "kaktus_user1" ];
  m = [ "mango_user1" ];
  v = [ "vaio_user1" ];
  Au = [ "Aurora" ];

  bk = [ "bonifacy_user1" "kaktus_user1" ];
  bm = [ "bonifacy_user1" "mango_user1" ];
  km = [ "kaktus_user1" "mango_user1" ];

  b-user0 = [ "mango_user1" "kaktus_user1" "mango_user0" ];
  m-user0 = [ "bonifacy_user1" "kaktus_user1" "mango_user0" ];
  k-user0 = [ "mango_user1" "bonifacy_user1" "mango_user0" ];

  guiPasswd = {
    user = "user0";
    password = "***((((((()))))))";
  };
in 
{
  services.syncthing = lib.mkMerge [
    (lib.mkIf (osConfig.networking.hostName == "kaktus") {
      enable = true;
      guiAddress = "loclhost:1002";
      key = "${./kaktus/key.pem}";
      cert = "${./kaktus/cert.pem}";
      overrideDevices = true;
      overrideFolders = true;
      settings = {
        gui = guiPasswd;
        localAnnounceEnabled = true;
        relaysEnabled = true;
        urAccepted = 3;
        devices = devs;
        folders = {
          "Documents" = {
            path = "~/Documents";
            devices = bm;
          };
          "Downloads" = {
            path = "~/Downloads";
            devices = bm;
          };
          "user0" = {
            path = "~/Zielony";
            devices = k-user0;
          };
        };
      };
    })
    (lib.mkIf (osConfig.networking.hostName == "bonifacy") {
      enable = true;
      guiAddress = "loclhost:1002";
      key = "${./bonifacy/key.pem}";
      cert = "${./bonifacy/cert.pem}";
      overrideDevices = true;
      overrideFolders = true;
      settings = {
        gui = guiPasswd;
        localAnnounceEnabled = true;
        relaysEnabled = true;
        urAccepted = 3;
        devices = devs;
        folders = {
          "Documents" = {
            path = "~/Documents";
            devices = km;
          };
          "Downloads" = {
            path = "~/Downloads";
            devices = km;
          };
          "user0" = {
            path = "~/Zielony";
            devices = b-user0;
          };
        };
      };
    })
    (lib.mkIf (osConfig.networking.hostName == "mango") {
      enable = true;
      guiAddress = "loclhost:1002";
      key = "${./mango/key.pem}";
      cert = "${./mango/cert.pem}";
      overrideDevices = true;
      overrideFolders = true;
      settings = {
        gui = guiPasswd;
        localAnnounceEnabled = true;
        relaysEnabled = true;
        urAccepted = 3;
        devices = devs;
        folders = {
          "Documents" = {
            path = "~/Documents";
            devices = bk;
          };
          "Downloads" = {
            path = "~/Downloads";
            devices = bk;
          };
          "user0" = {
            path = "~/Zielony";
            devices = m-user0;
          };
        # With Aurora:
          "<Aurora>.SeedVaultAndroidBackup" = {
            path = "~/.SeedVaultAndroidBackup";
            devices = Au;
          };
          "<Aurora>Pictures/Aurora/Photos" = {
            path = "~/Pictures/Aurora/Photos";
            devices = Au;
          };
          "<Aurora>Pictures/Aurora/Pictures" = {
            path = "~/Pictures/Aurora/Pictures";
            devices = Au;
          };
          "<Aurora>Downloads" = {
            path = "~/Downloads";
            devices = Au;
          };
        };
      };
    })
    (lib.mkIf (osConfig.networking.hostName == "vaio") {
      enable = true;
      guiAddress = "loclhost:1002";
      key = "${./vaio/key.pem}";
      cert = "${./vaio/cert.pem}";
      overrideDevices = true;
      overrideFolders = true;
      settings = {
        gui = guiPasswd;
        localAnnounceEnabled = true;
        relaysEnabled = true;
        urAccepted = 3;
        devices = devs;
        folders = {
        };
      };
    })
  ];
}

