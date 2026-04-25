{ config, ... }:
{
  services.zfs = {
    autoScrub = {
      enable = true;
      interval = "monthly";
    };
    autoSnapshot.enable = true;
  };
  networking.hostId = "00000000";
}