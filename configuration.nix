{ config, pkgs-stable, pkgs-unstable, lib, inputs, ... }:

{
  imports =
    [
      ./users.nix
      ./packages.nix
      ./systemd-services.nix
      ./scripts/scripts.nix
      ./user-interfaces/user-interfaces.nix
      ./tlp.nix
    ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs-stable.linuxPackages;
    kernel.sysctl."vm.swappiness" = 80;
#    supportedFilesystems = [ "zfs" ];
  };

  networking.networkmanager.enable = true;

  console.keyMap = "pl";

  time.timeZone = "Europe/Warsaw";

  i18n = {
    defaultLocale = "en_GB.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "pl_PL.UTF-8";
      LC_IDENTIFICATION = "pl_PL.UTF-8";
      LC_MEASUREMENT = "pl_PL.UTF-8";
      LC_MONETARY = "pl_PL.UTF-8";
      LC_NAME = "pl_PL.UTF-8";
      LC_NUMERIC = "pl_PL.UTF-8";
      LC_PAPER = "pl_PL.UTF-8";
      LC_TELEPHONE = "pl_PL.UTF-8";
      LC_TIME = "pl_PL.UTF-8";
    };
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs-stable.kdePackages.xdg-desktop-portal-kde
    ];
  };

  environment = {
    variables.EDITOR = "vim";
    sessionVariables.NIXOS_OZONE_WL = "1";
  };

  services = {
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };
    printing = {
      enable = true;
      openFirewall = true;
      drivers = [
        pkgs-stable.samsung-unified-linux-driver
        pkgs-stable.hplip
      ];
    };
    clamav = {
      daemon.enable = true;
      updater.enable = true;
    };
    fwupd.enable = true;
  };

  # Bluetooth
  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings.General.Experimental = true;
    };
  };
  

  # Enable sound with pipewire.
  security = {
    rtkit.enable = true;
    polkit.enable = true;
    audit.enable = true;
    auditd.enable = true;
  };

  virtualisation = {
    libvirtd.enable = true;
    #waydroid.enable = true;
  };
  
  system.autoUpgrade = {
    enable = true;
    flake = inputs.self.outPath;
    dates = "daily";
  };

  nix = { 
    extraOptions = ''
      access-tokens = github.com=**********************************************************************************
    '';
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 120d";
    };
  };

  programs = {
    virt-manager.enable = true;
    kdeconnect.enable = true;
    steam.enable = true;
  };

  networking = {
    firewall.enable = true;
  };

  system.stateVersion = "24.11"; # Did you read the comment? Yes.
}
