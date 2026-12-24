# Shared portable config (aliases, env, functions) lives in ~/.shellrc
[ -f ~/.shellrc ] && source ~/.shellrc

# ---- prompt ----
autoload -Uz add-zsh-hook
autoload -U colors && colors

# Git branch with 3-state color: green clean, yellow unstaged/untracked, red staged.
_set_git_prompt() {
  local branch color
  branch=$(git --no-optional-locks symbolic-ref --short HEAD 2>/dev/null) \
    || branch=$(git --no-optional-locks rev-parse --short HEAD 2>/dev/null) \
    || { _git_prompt=""; return; }
  if ! git --no-optional-locks diff-index --cached --quiet HEAD -- 2>/dev/null; then
    color="red"
  elif ! git --no-optional-locks diff --quiet 2>/dev/null \
       || [[ -n $(git --no-optional-locks ls-files --others --exclude-standard 2>/dev/null) ]]; then
    color="yellow"
  else
    color="green"
  fi
  _git_prompt="%F{${color}}(${branch})%f"
}
add-zsh-hook precmd _set_git_prompt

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
PROMPT='${_kube_warn}${_venv_prompt}%n@%m %F{green}%(4~|.../%3~|%~) ${_git_prompt}%F{white}$ '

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

# worktrunk (git worktrees); config in ~/.config/worktrunk/config.toml
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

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
# Prefer user install at ~/.fzf.zsh, then Homebrew, then the system package.
if [ -f ~/.fzf.zsh ]; then
  source ~/.fzf.zsh
elif [ -f /opt/homebrew/opt/fzf/shell/key-bindings.zsh ]; then
  source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
  [ -f /opt/homebrew/opt/fzf/shell/completion.zsh ] && \
    source /opt/homebrew/opt/fzf/shell/completion.zsh
elif [ -f /usr/share/fzf/shell/key-bindings.zsh ]; then
  source /usr/share/fzf/shell/key-bindings.zsh
elif [ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]; then
  # Debian/Ubuntu fzf package location
  source /usr/share/doc/fzf/examples/key-bindings.zsh
  source /usr/share/doc/fzf/examples/completion.zsh
fi

# Shift-Tab to accept the ghost autosuggestion (Tab stays for fzf-tab/completion)
bindkey '^[[Z' autosuggest-accept

# Machine-specific config, not tracked in dotfiles
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
