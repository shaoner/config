# ---------------------------------------
# OPTIONS
# ---------------------------------------

# No Beep
unsetopt beep
unsetopt hist_beep
unsetopt list_beep
# Handle >|
#unsetopt clobber
# Ctrl+D = logout
unsetopt ignore_eof
# Display exit status
unsetopt print_exit_value
# Ask when removing all
unsetopt rm_star_silent
# Fix the command if unknown
#setopt correct
# Remove useless jokers
setopt nullglob
#setopt menu_complete
#unsetopt list_ambiguous
# Remove useless / after a space
#setopt auto_remove_slash
# No completion for hidden files
#unsetopt glob_dots
# Handle symbolic links
setopt chase_links
# Write command without executing in history search
setopt hist_verify
# Change directory without using cd
setopt auto_cd
# Push directory on the stack during cd
setopt auto_pushd
# Ignore stack elements that already exist
setopt pushd_ignore_dups
# Don't display stack after push/pop
setopt pushd_silent
# "pushd" = "pushd $HOME"
setopt pushd_to_home
# Extending globing
# setopt extendedglob
setopt numericglobsort
# jobs in background set to 0
unsetopt bg_nice
# don't send hup to processes
unsetopt hup
# IFS support
setopt shwordsplit

      # setopt shwordsplit
      # setopt incappendhistory
      # setopt histfindnodups
      # setopt histreduceblanks
      # setopt histverify
      # setopt nocaseglob # Case insensitive globbing
      # setopt rcexpandparam # Array expension with parameters
      # #setopt nocheckjobs # Don't warn about running processes when exiting
      # setopt appendhistory # Immediately append history instead of overwriting
      # unsetopt histignorealldups # If a new command is a duplicate, do not remove the older one
      # setopt interactivecomments
      # zstyle ':completion:*' format "%B->%b$lgreen %d"
      # zstyle ':completion:*' auto-description 'specify: %d'
      # zstyle ':completion:*' max-errors 3 numeric
      # zstyle ':completion:*' completer _complete _correct _approximate
      # zstyle ':completion:*' group-name '''
      # zstyle ':completion:*' insert-unambiguous true
      # zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
      # zstyle ':completion:*' matcher-list ''' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=** r:|=**'
      # zstyle ':completion:*' max-errors 1m
      # zstyle ':completion:*' menu select=5
      # zstyle ':completion:*' original true
      # zstyle ':completion:*' squeeze-slashes true
      
      # zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
      # zstyle ':completion:*' completions 1
      # zstyle ':completion:*' glob 1
      # zstyle ':completion:*' group-name ""
      # zstyle ':completion:*' verbose true
      # zstyle ':completion:*' rehash true                              # automatically find new executables in path
      # # Speed up completions
      # zstyle ':completion:*' accept-exact '*(N)'
      # zstyle ':completion:*' use-cache on
      # mkdir -p "$(dirname ${config.xdg.cacheHome}/zsh/completion-cache)"
      # zstyle ':completion:*' cache-path "${config.xdg.cacheHome}/zsh/completion-cache"
      # #WORDCHARS=''${WORDCHARS//\/[&.;]}                                 # Don't consider certain characters part of the word
