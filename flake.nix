{
  description = "Nixos config flake";

  inputs = {
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-24-11.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-25-05.url = "github:nixos/nixpkgs/nixos-25.05";
    nixpkgs-25-11.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    nix-index-db = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
      inputs.home-manager.follows = "home-manager";
    };
    #nixos-cosmic.url = "github:lilyinstarlight/nixos-cosmic";
    cosmic-manager = {
      url = "github:HeitorAugustoLN/cosmic-manager";
      inputs = {
        nixpkgs.follows = "nixpkgs-unstable";
        home-manager.follows = "home-manager";
      };
    };

    fynedesk.url = "gitlab:miro-zamiro/nixos-fynedesk";
    py_screen_size.url = "gitlab:miro-zamiro/py-screen-size";
    daikokuten.url = "gitlab:miro-zamiro/daikokuten";

    hyprland.url = "github:hyprwm/Hyprland";
  };
  nixConfig = {
    extra-substituters = [
      "https://cache.nixos.org"
      "https://nix-community.cachix.org"
      "https://hyprland.cachix.org"
      "https://cosmic.cachix.org/"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "cosmic.cachix.org-1:Dya9IyXD4xdBehWjrkPv6rtxpmMdRel02smYzA85dPE="
    ];
  };
  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    nixpkgs-24-11,
    nixpkgs-25-05,
    nixpkgs-stable,
    nix-flatpak,
    home-manager,
    nix-index-db,
    plasma-manager,
    #nixos-cosmic,
    cosmic-manager,
    fynedesk,
    py_screen_size,
    daikokuten,
    ...
  }@inputs:
  let
    system = "x86_64-linux";
    args = {
      inherit inputs;
      inherit system;
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-24-11 = import nixpkgs-24-11 {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-25-05 = import nixpkgs-25-05 {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };
    };
    speciArgs = {
      inherit inputs;
      inherit system;
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-24-11 = import nixpkgs-24-11 {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-25-05 = import nixpkgs-25-05 {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };
      flake-inputs = inputs;
    };
    in
  {
    nixosConfigurations = {
### mango ###
      mango = nixpkgs-unstable.lib.nixosSystem {
        specialArgs = args;
        modules = [
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = speciArgs;
              sharedModules = [
                plasma-manager.homeModules.plasma-manager
                cosmic-manager.homeManagerModules.cosmic-manager
              ];
              users = {
                user0 = import ./home-manager/user0/home.nix;
                user1 = import ./home-manager/user1/home.nix;
              };
            };
          }
          nix-index-db.nixosModules.nix-index
          #nixos-cosmic.nixosModules.default
          ./configuration.nix
          ./hosts/mango/import.nix
          #./user-interfaces/enlightenment.nix
        ];
      };
### filemon ###
      filemon = nixpkgs-unstable.lib.nixosSystem {
        specialArgs = args;
        modules = [
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = args;
              sharedModules = [
                plasma-manager.homeModules.plasma-manager
                cosmic-manager.homeManagerModules.cosmic-manager
              ];
              users = {
                user0 = import ./home-manager/user0/home.nix;
                user1 = import ./home-manager/user1/home.nix;
              };
            };
          }
          nix-index-db.nixosModules.nix-index
          #nixos-cosmic.nixosModules.default
          ./configuration.nix
          ./hosts/filemon/import.nix
        ];
      };
### kaktus ###
      kaktus = nixpkgs-unstable.lib.nixosSystem {
        specialArgs = args;
        modules = [
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = args;
              sharedModules = [
                plasma-manager.homeModules.plasma-manager
                cosmic-manager.homeManagerModules.cosmic-manager
              ];
              users = {
                user0 = import ./home-manager/user0/home.nix;
                user1 = import ./home-manager/user1/home.nix;
              };
            };
          }
          nix-index-db.nixosModules.nix-index
          #nixos-cosmic.nixosModules.default
          ./configuration.nix
          ./hosts/kaktus/import.nix
        ];
      };
### horsie ###
      horsie = nixpkgs-unstable.lib.nixosSystem {
        specialArgs = args;
        modules = [
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = args;
              sharedModules = [
                plasma-manager.homeModules.plasma-manager
                cosmic-manager.homeManagerModules.cosmic-manager
              ];
              users = {
                user0 = import ./home-manager/user0/home.nix;
                user1 = import ./home-manager/user1/home.nix;
              };
            };
          }
          nix-index-db.nixosModules.nix-index
          #nixos-cosmic.nixosModules.default
          ./configuration.nix
          ./hosts/horsie/import.nix
        ];
      };
### bonifacy ###
      bonifacy = nixpkgs-unstable.lib.nixosSystem {
        specialArgs = args;
        modules = [
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = args;
              sharedModules = [
                plasma-manager.homeModules.plasma-manager
                cosmic-manager.homeManagerModules.cosmic-manager
              ];
              users = {
                user0 = import ./home-manager/user0/home.nix;
                user1 = import ./home-manager/user1/home.nix;
              };
            };
          }
          nix-index-db.nixosModules.nix-index
          #nixos-cosmic.nixosModules.default
          ./configuration.nix
          ./hosts/bonifacy/import.nix
        ];
      };
    };
  };
}
