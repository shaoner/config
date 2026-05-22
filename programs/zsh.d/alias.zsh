# ---------------------------------------
# ALIAS
# ---------------------------------------

# Base
alias reload='source ~/.zshrc'
alias cp='cp -v'
alias mv='mv -i -v'
alias rm='rm -i -v'
alias p='cd ..'
alias m='make'

# List
alias ls='ls --classify --tabsize=0 --literal --color=auto --show-control-chars --human-readable'
alias ll='ls -l'
alias la='ls -la'
alias l='la'
alias lt='tree'
alias -- lta='tree -a'

# Grep
alias gr='rg --hidden -u --no-ignore-files'
alias gri='gr -i'

# Emacs
alias e='emacsclient --alternate-editor "" -nw' # tty
alias ec='emacsclient --alternate-editor "" -c' # gui
alias se='sudoedit'

# Nix
alias nhs='nh search'

# Git
alias gs='git status -s'
alias gc='git commit --cleanup=default -m'
alias gp='git push'
alias gpf='gp -f'
alias gl='git l'
alias gll='git lo'
alias gaf='git add'
alias ga='gaf -p'
alias gcp='git cherry-pick'
alias grb='git rebase'
alias grbi='grb -i'
alias grbc='grb --continue'
alias gbr='git branch --verbose --abbrev'
alias gsdiff='git diff --cached'
