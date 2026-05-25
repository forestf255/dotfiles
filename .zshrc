# Shared portable config (aliases, env, functions) lives in ~/.shellrc
[ -f ~/.shellrc ] && source ~/.shellrc

# ---- prompt ----
autoload -Uz add-zsh-hook vcs_info
add-zsh-hook precmd vcs_info
zstyle ':vcs_info:git:*' formats '(%b)'

autoload -U colors && colors

# Warn when kubectl is pointed at a non-dev context.
_set_kube_warn() {
  local ctx
  ctx=$(kubectl config current-context 2>/dev/null)
  if [[ -n "$ctx" && "$ctx" != *dev* ]]; then
    _kube_warn="%F{yellow}[CAUTION: K8S PROD CONTEXT]%f "
  else
    _kube_warn=""
  fi
}
add-zsh-hook precmd _set_kube_warn

# Color the active Python venv name.
_set_venv_prompt() {
  if [[ -n "$VIRTUAL_ENV" ]]; then
    _venv_prompt="%F{blue}(${VIRTUAL_ENV:t})%f "
  else
    _venv_prompt=""
  fi
}
add-zsh-hook precmd _set_venv_prompt

setopt PROMPT_SUBST
PROMPT='${_kube_warn}${_venv_prompt}%n@%m %F{green}%~ %F{red}${vcs_info_msg_0_}%F{white}$ '

# ---- history ----
HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000

# ---- editing ----
bindkey -v
bindkey -M viins 'jk' vi-cmd-mode

# Edit line in vim with ctrl-e
autoload edit-command-line
zle -N edit-command-line
bindkey '^e' edit-command-line

# Fix ctrl-arrow skipping words
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# ---- completion ----
# Extra completion definitions; must come before compinit.
fpath=(~/.zsh/zsh-completions/src $fpath)

autoload -Uz compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
compinit
_comp_options+=(globdots)

# Vim keys in the tab-complete menu (requires zsh/complist above).
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history

# Reuse git's completion for our git aliases.
compdef _git ga=git-add
compdef _git gb=git-branch
compdef _git gco=git-checkout
compdef _git gcm=git-commit
compdef _git gl=git-log
compdef _git gr=git-rebase
compdef _git gs=git-status

# fzf-tab: replace zsh's default tab menu with an fzf picker.
# Must be after compinit/compdef, before autosuggestions and syntax-highlighting.
[ -f ~/.zsh/fzf-tab/fzf-tab.plugin.zsh ] && source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

# ---- plugins ----
# Plugins are installed by ~/bin/dotfiles-bootstrap.
[ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ] && \
  source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
# zsh-syntax-highlighting must be sourced last
[ -f ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && \
  source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# fzf key bindings (Ctrl-R history, Ctrl-T file picker, Alt-C cd).
# Prefer user install at ~/.fzf.zsh, fall back to the system package.
if [ -f ~/.fzf.zsh ]; then
  source ~/.fzf.zsh
elif [ -f /usr/share/fzf/shell/key-bindings.zsh ]; then
  source /usr/share/fzf/shell/key-bindings.zsh
fi

# Ctrl+Space to accept the ghost autosuggestion (Tab stays for fzf-tab/completion)
bindkey '^ ' autosuggest-accept
