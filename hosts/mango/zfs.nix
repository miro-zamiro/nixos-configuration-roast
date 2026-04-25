{ config, ... }:
{
  services.zfs = {
    autoScrub = {
      enable = true;
      interval = "monthly";
    };
    autoSnapshot.enable = true;
  };
}