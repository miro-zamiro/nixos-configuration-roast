{ pkgs }:

pkgs.writeShellScriptBin "plasma-manager" ''
  ~/.local/share/plasma-manager/run_all.sh
''
#  ${pkgs.home-manager}/bin/home-manager switch