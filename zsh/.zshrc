# add devbox bits to zsh
fpath+=($DEVBOX_GLOBAL_PREFIX/share/zsh/site-functions $DEVBOX_GLOBAL_PREFIX/share/zsh/$ZSH_VERSION/functions $DEVBOX_GLOBAL_PREFIX/share/zsh/vendor-completions)
autoload -U compinit && compinit
# initialize apps
# direnv
eval "$(direnv hook zsh)"
# atuin
if [[ $options[zle] = on ]]; then
  eval "$(atuin init zsh )"
fi
# starship
eval "$(starship init zsh)"
# editor
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi
# yazi: `y` changes into the directory you exit yazi in
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}
# zoxide (interactive shells only; breaks non-interactive shells like Claude Code)
if [[ -o interactive ]]; then
  eval "$(zoxide init zsh --cmd cd)"
fi
