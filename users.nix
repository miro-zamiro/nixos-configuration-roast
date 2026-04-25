{ config, ...}:

{
  users = {
    users = {
      user0 = {
        isNormalUser = true;
        description = "user0";
        extraGroups = [ "networkmanager" "wheel" "libvirtd" "nix" "input" ];
        linger = true;
      };
      user1 = {
        isNormalUser = true;
        description = "user1";
        extraGroups = [ "networkmanager" "helkaz" ];
        linger = true;
      };
    };
    groups = {
      nix = {};
    };
  };
}
