{ pkgs }:

pkgs.writeShellScriptBin "nixos-update" ''
  if [[ $1 == "--fast" ]]
  then
    ${pkgs.nixos-rebuild}/bin/nixos-rebuild switch --verbose --show-trace --fast
  else
    ${pkgs.nix}/bin/nix flake update --flake /etc/nixos
    ${pkgs.nixos-rebuild}/bin/nixos-rebuild switch --verbose --show-trace
    ${pkgs.nix}/bin/nix-collect-garbage --delete-older-than 30d
    ${pkgs.nix}/bin/nix-env --delete-generations +10
  fi
''