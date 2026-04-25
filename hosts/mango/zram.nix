{ config, ... }:
{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    writebackDevice = null; # change it to absolute path of zvolume: https://search.nixos.org/options?channel=25.11&include_modular_service_options=1&include_nixos_options=1&query=zramSwap&show=option:zramSwap.writebackDevice
  };
}