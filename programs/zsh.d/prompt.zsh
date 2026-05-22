# Purification
# by Matthieu Cneude
# https://github.com/Phantas0s/purification

# Based on:

# Purity
# by Kevin Lanni
# https://github.com/therealklanni/purity
# MIT License

# prompt:
# %F => color dict
# %f => reset color
# %~ => current path
# %* => time
# %n => username
# %m => shortname host
# %B / %b => bold
# %(?..) => prompt conditional - %(condition.true.false)

typeset -A colors=(
  white   %F{white}
  green   %F{040}
  pink    %F{171}
  blue    %F{033}
  red     %F{160}
  gold    %F{214}
  bold    %B
  nobold  %b
  off     %f%b
)

__setup_prompt_git_branch() {
    autoload -Uz vcs_info 
    precmd_vcs_info() { vcs_info }
    precmd_functions+=( precmd_vcs_info )
    setopt prompt_subst
    zstyle ':vcs_info:git:*' formats '%b'
}

__prompt_precmd() {
    # Pass a line before each prompt
    print -P ''
}

__rprompt() {
    cur_path="$colors[green]%~$colors[off]"
    sep_start="%B[%b"
    sep_end="%B]%b"
    rprompt="${sep_start}${cur_path}${sep_end}"
    if [ ! -z "${vcs_info_msg_0_}" ]; then
        branch="${vcs_info_msg_0_}"
        styled_branch="${sep_start}${colors[gold]}${branch}${colors[off]}${sep_end}"
        echo "${rprompt}${styled_branch}"
    else
        echo "$rprompt"
    fi
}

__setup_prompt() {
    autoload -Uz add-zsh-hook
    add-zsh-hook precmd __prompt_precmd

    color_root="$colors[red]"
    color_user="$colors[blue]"
    machine="%(!.$color_root.$color_user)%m$color[off]"
    pr="${colors[bold]}${colors[green]}#${colors[off]}"
    color_ps2="$colors[blue]"

    __setup_prompt_git_branch
    RPROMPT='$(__rprompt)'
    PROMPT=$'${machine}${pr} '
    PS2="$color_ps2>%f"
}

__setup_prompt
