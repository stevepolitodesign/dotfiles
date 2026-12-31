export VISUAL=nvim
export EDITOR=$VISUAL

alias ll="ls -al"
alias config='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# zsh can switch to vi keys when EDITOR contains "vi"
bindkey -e

# Delete, Home and End
bindkey "^[[3~" delete-char
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

g() {
  if [[ $# -gt 0 ]]; then
    git "$@"
  else
    git status
  fi
}

eval "$(mise activate zsh)"
export PATH="$HOME/.local/share/mise/shims:$PATH"
export PATH="$HOME/.local/bin:$PATH"
