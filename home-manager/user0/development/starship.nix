{config, ...}:
{
  home.file.".config/starship.toml".source = ./dotfiles/starship.toml;

  programs.starship = {
    enable = true;
 };
}