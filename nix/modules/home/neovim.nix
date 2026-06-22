{ config, ... }:
{
  # neovim 本体は modules/home/packages.nix で導入済み。
  # ここでは設定ディレクトリ (~/.config/nvim) を dotfiles の実体へリンクする。
  # lazy.nvim が lazy-lock.json を更新するため、nix store 経由の read-only リンクではなく
  # out-of-store symlink で実体へ直接張り、編集・lock 更新をそのまま git 管理できるようにする。
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/work/dotfiles/nvim";
}
