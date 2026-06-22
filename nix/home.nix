{ ... }:
{
  imports = [
    ./modules/home/packages.nix
    ./modules/home/git.nix
    ./modules/home/zsh.nix
    ./modules/home/claude.nix
    ./modules/home/neovim.nix
  ];

  home.username = "ikedaakihisa";
  home.homeDirectory = "/Users/ikedaakihisa";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
