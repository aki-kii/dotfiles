# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Paths

## general
export PATH="$HOME/.local/bin:$PATH"

## MySQL
export PATH="/opt/homebrew/opt/mysql@8.0/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/ikedaakihisa/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# nix
. "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"

# mise
eval "$(mise activate zsh)"

# zsh-autosuggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey '^f' autosuggest-accept

# zsh-syntax-highlighting
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# fzf
source <(fzf --zsh)
export FZF_DEFAULT_OPTS='--bind "ctrl-j:down,ctrl-k:up"'
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# p10k
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Aliases
## General
alias ll='ls -la'

## IDE
alias z="zed ."

## fzf
alias g='target=$(ghq list | fzf) && [ -n "$target" ] && cd "$(ghq root)/$target"'
alias sw='git switch $(git branch | fzf); git branch'

## MySQL
alias mysql-mates-local='mysql -u root -proot -h 127.0.0.1 -P3311'

## Zsh
alias edit-zsh='vi ~/.zshrc'
alias reload-zsh='source ~/.zshrc'

## Ghostty
alias edit-ghostty='vi ~/.config/ghostty/config'

# Vite+ bin (https://viteplus.dev)
. "$HOME/.vite-plus/env"
