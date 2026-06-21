#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Nix 未導入なら Determinate Nix Installer で導入（flakes 既定有効）
if ! command -v nix >/dev/null 2>&1; then
  echo "Installing Nix (Determinate)..."
  curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install --no-confirm
  # 現シェルに nix を読み込む
  if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
    . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
  fi
fi

# home-manager のデフォルト設定ディレクトリを dotfiles の nix/ に向ける
# （以後どこからでも引数なしの `home-manager switch` で適用できる）
mkdir -p "$HOME/.config"
ln -sfn "$(pwd)/nix" "$HOME/.config/home-manager"

# home-manager 適用（未導入でも nix run で可）。-b bak で既存ファイルを自動退避
nix run home-manager -- switch -b bak
