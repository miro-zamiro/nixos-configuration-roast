{ config, pkgs-stable, ... }:
{
  services.xserver = {
#    enable = true;
    #videoDrivers = [ "nvidia" ];
  };

  hardware = {
    graphics.enable = true;
    #nvidia = {
     # open = true;
      #modesetting.enable = true;

      #powerManagement.enable = false;
      #powerManagement.finegrained = false; # turns GPU off

      #nvidiaSettings = true;
      #package = config.boot.kernelPackages.nvidiaPackages.stable;
    #}; #*/
  };
}
