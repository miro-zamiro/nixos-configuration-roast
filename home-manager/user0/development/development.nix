{ config, pkgs, lib, pkgs-25-05, pkgs-stable, pkgs-unstable, inputs, ... }:

{
  imports = [
    ./fish.nix
    ./ghostty.nix
    ./kitty.nix
    ./packages.nix
    ./starship.nix
    ./vim.nix
    ./zsh.nix
  ];

  programs = {
    vscode = {
      enable = true;
      package = pkgs-stable.vscodium;
      # https://nix-community.github.io/home-manager/options.xhtml#opt-programs.vscode.enable
      profiles.default = {
        extensions = with pkgs-stable.vscode-extensions; [
          rust-lang.rust-analyzer
          bbenoist.nix
          jnoortheen.nix-ide
          ms-python.python
          ms-python.debugpy
          ms-pyright.pyright

          tamasfe.even-better-toml
          # themes:
          sdras.night-owl
        ];
        enableExtensionUpdateCheck = true;
        enableUpdateCheck = true;
      };
    };
    git = {
      enable = true;
      settings = {
        user = {
          name = "miro-zamiro";
          email = "some-mail@some.domain";
        };
        safe.directory = "/etc/nixos";
        push.autoSetupRemote = true;
        core.editor = "vim";
        init.defaultBranch = "main";
      };
      package = pkgs-stable.gitFull;
    };
    emacs = {
      enable = true;
      package = pkgs-stable.emacs;
    };
    bash = {
      enable = true;
      bashrcExtra = "eval \"$(starship init bash)\"";
    };
  };
}
