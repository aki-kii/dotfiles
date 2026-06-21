{ pkgs, ... }:
{
  home.packages = with pkgs; [
    git
    fzf
    tree
    docker-compose
    tmux
    bun # Claude Code Channels (Discord MCP) 用にグローバル提供
    neovim
    lazygit
    gitleaks
    gh
    ghq
  ];
}
