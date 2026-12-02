# Interactive zsh inside the container (Incus container `dev` on carya; admin branch
# "carya-incus"): the portable part of carya's .zshrc. The environment (PATH,
# CLAUDE_CONFIG_DIR, DEV_CONTAINER) comes from ~/.zshenv, which the container setup writes;
# this file only shapes interactive shells.

HISTFILE=~/.histfile
HISTSIZE=40000
SAVEHIST=40000
bindkey -v

autoload -Uz compinit
compinit

export EDITOR=vim

# --- Aliases (from carya's .zshrc; host-only ones left out) ---
alias ls='ls -hF --color=tty'
alias lls='ls -alh'
alias lsh='ls -alh . | head'
alias lsw='ls -alh . | wc'
alias ddf='df -kh'
alias ddu='du -sh'
alias vi='vim'
alias grep='grep --color -n'
alias RR='R --no-restore-data --no-save'
alias rvn='R --no-restore-data'
alias rvn_clean='R --vanilla'
alias ipy='ipython --TerminalInteractiveShell.editing_mode=vi'
# One long-lived zellij session: attach to it, or create it.
alias zj='zellij attach --create main'

# --- Prompt: carya's, with an [in] tag (paths are the same on both; the tag tells them apart) ---
autoload -U colors && colors
PROMPT='%F{28}[in]%f %F{magenta}%D{%m.%d}%f %F{cyan}%T %m:%f%F{blue}%~$%f '

autoload -Uz add-zsh-hook

# Terminal title: in:<dir>
_title_precmd() { print -Pn '\e]0;in:%~\a' }
add-zsh-hook precmd _title_precmd

# --- Prompt marks (OSC 133) ---
# Tell the terminal (and zellij) where each prompt, command and its output start, so it can
# jump between prompts (zellij: Ctrl Up / Ctrl Down) and select a command's output.
# A = prompt start, B = end of prompt (input starts), C = command output starts, D = command done.
_osc133_precmd() { print -n '\e]133;D\a\e]133;A\a' }
_osc133_preexec() { print -n '\e]133;C\a' }
add-zsh-hook precmd _osc133_precmd
add-zsh-hook preexec _osc133_preexec
PROMPT="${PROMPT}%{"$'\e]133;B\a'"%}"

# --- Steady cursor (Paseo's terminal and many others blink by default) ---
# DECSCUSR: 2 = steady block (vi command mode), 6 = steady bar (insert mode).
function zle-keymap-select zle-line-init {
  if [[ $KEYMAP == vicmd ]]; then
    printf '\e[2 q'
  else
    printf '\e[6 q'
  fi
}
zle -N zle-keymap-select
zle -N zle-line-init
