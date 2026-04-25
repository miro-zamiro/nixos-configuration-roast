{ config, lib, pkgs-stable, osConfig, pkgs, ... }:
# nix-shell -p syncthing --run "syncthing generate --config <name_of_a_node>/"
let
  guiPasswd = {
    user = "user0";
    password = "***************************************************";
  };
  devs = {
    "mango_user0" = { id = "***"; };
    "bonifacy_user0" = { id = "*******"; };
    "kaktus_user0" = { id = "********"; };

    "horsie_user0" = { id = "********"; };

    "Mormegil" = { id = "*********"; };
    "Minas_Ithil" = { id = "**********"; };

    "mango_user1" = { id = "*************"; };
  };
  stPackage = pkgs-stable.syncthing;
# computers:
  m = [ "mango_user0" ];
  b = [ "bonifacy_user0" ];
  k = [ "kaktus_user0" ];
  v = [ "horsie_user0" ];
# phones:
  M = [ "Mormegil" ];
  I = [ "Minas_Ithil" ];
# combinations:
  d12 = [ "mango_user0" "bonifacy_user0" ];
  d13 = [ "mango_user0" "kaktus_user0" ];
  d1v = [ "mango_user0" "horsie_user0" ];
  d23 = [ "bonifacy_user0" "kaktus_user0" ];
  d2v = [ "bonifacy_user0" "horsie_user0" ];
  d3v = [ "kaktus_user0" "horsie_user0" ];
  d123 = [ "mango_user0" "bonifacy_user0" "kaktus_user0" ];
  d12v = [ "mango_user0" "bonifacy_user0" "horsie_user0" ];
  d13v = [ "mango_user0" "kaktus_user0" "horsie_user0" ];
  d23v = [ "bonifacy_user0" "kaktus_user0" "horsie_user0" ];
# computer combinations:
  mk = [ "mango_user0" "kaktus_user0" ];
  mb = [ "mango_user0" "bonifacy_user0" ];
  bk = [ "bonifacy_user0" "kaktus_user0" ];

  m-user0 = [ "bonifacy_user0" "kaktus_user0" "mango_user1" ];
  b-user0 = [ "mango_user0" "kaktus_user0" "mango_user1" ];
  k-user0 = [ "bonifacy_user0" "mango_user0" "mango_user1" ];
in
{
  services.syncthing = lib.mkMerge [
    (lib.mkIf (osConfig.networking.hostName == "mango") {
      enable = true;
      guiAddress = "loclhost:1001";
      package = stPackage;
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
            devices = k;
          };
          "Downloads" = {
            path = "~/Downloads";
            devices = bk;
          };
          "user0" = {
            path = "~/HelKaz";
            devices = m-user0;
          };
        # Minas Ithil:
          "<Minas Ithil>Downloads" = {
            path = "~/Downloads";
            devices = I;
          };
          "<Minas Ithil>Photos-upload" = {
            path = "~/Pictures/Mormegil";
            devices = I;
          };
          "<Minas Ithil>Pictures" = {
            path = "~/Pictures";
            devices = I;
          };
          "<Minas Ithil>vimwiki" = {
            path = "~/vimwiki";
            devices = I;
          };
        };
      };
    })
    (lib.mkIf (osConfig.networking.hostName == "bonifacy") {
      enable = true;
      guiAddress = "loclhost:1001";
      package = stPackage;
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
          "Downloads" = {
            path = "~/Downloads";
            devices = mk;
          };
          "user0" = {
            path = "~/HelKaz";
            devices = b-user0;
          };
        };
      };
    })
    (lib.mkIf (osConfig.networking.hostName == "kaktus") {
      enable = true;
      guiAddress = "loclhost:1001";
      package = stPackage;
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
            devices = m;
          };
          "Downloads" = {
            path = "~/Downloads";
            devices = mb;
          };
          "user0" = {
            path = "~/HelKaz";
            devices = k-user0;
          };
        };
      };
    })
    (lib.mkIf (osConfig.networking.hostName == "horsie") {
      enable = true;
      guiAddress = "loclhost:1001";
      package = stPackage;
      key = "${./horsie/key.pem}";
      cert = "${./horsie/cert.pem}";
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
