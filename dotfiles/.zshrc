# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=40000
SAVEHIST=40000
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
#
zstyle :compinstall filename '/home/xian/.zshrc'
export EDITOR=/usr/bin/vim

autoload -Uz compinit
compinit
# End of lines added by compinstall

#########################################
# xian config
########################################
#
#
export PGDATABASE=covid
export PGHOST=/var/run/postgresql
## one ssh-agent shared across shells 
## https://unix.stackexchange.com/questions/90853/how-can-i-run-ssh-add-automatically-without-a-password-prompt
if [ ! -S ~/.ssh/ssh_auth_sock ]; then
  eval `ssh-agent`
  ln -sf "$SSH_AUTH_SOCK" ~/.ssh/ssh_auth_sock
fi
export SSH_AUTH_SOCK=~/.ssh/ssh_auth_sock

## add rustup
export PATH=$PATH:~/bin:~/admin/bin:$HOME/.cargo/bin
## bob/nvim
export PATH=$PATH:$HOME/.local/share/bob/nvim-bin 
## flatpak bins
#export PATH=$PATH:~/.local/share/flatpak/exports/bin
# shell/cli related


# the alias the function below replaced, still set in a shell that re-reads this file
unalias claude.home 2>/dev/null
# claude.home: the second login, never started in ~ itself: its config
# folder is ~/.claude.home, so in ~ it would also read ~/.claude/settings.json
# as the home folder's project settings and record a stale copy of every
# plugin (~/.claude/README.md, "Separate in each folder")
function claude.home {
    if [[ $PWD == $HOME ]]; then
        print -u2 "claude.home: not from ~; cd into a project first"
        return 1
    fi
    CLAUDE_CONFIG_DIR=~/.claude.home command claude "$@"
}
## start ssh tunnel to cloud with control socket
## Remote vs local: https://iximiuz.com/en/posts/ssh-tunnels/
## Control socket: https://unix.stackexchange.com/questions/83806/how-to-kill-ssh-session-that-was-started-with-the-f-option-run-in-background
##
alias my.ssh.start="ssh -f -N -M -S ~/.ssh/.socket.cloud -R 0.0.0.0:55022:localhost:22 cloud & echo 'Check .ssh/.socket.cloud'"
## close tunnel
alias my.ssh.stop="ssh -S ~/.ssh/.socket.cloud -O exit cloud"

# 
alias ipy='ipython --TerminalInteractiveShell.editing_mode=vi'
alias disp='export DISPLAY=:0.0'
alias ls='ls -hF --color=tty'                 # classify files in colour
alias lls='ls -alh'                 
alias lsh='ls -alh . | head'                 
alias lsw='ls -alh . | wc'                 
## other double-letter customs
alias ddf='df -kh'
alias ddu='du -sh'
alias RR='R --no-restore-data --no-save'
alias vi='vim'
alias grep='grep --color -n'
alias rvn='R --no-restore-data'
alias rvn_clean='R --vanilla'
## zsh key bindings
bindkey '^R' history-incremental-search-backward
## my bin
#export PATH=$PATH:~/bin:~/src/gocode/bin
export PAGER=less
export LESS="-iMSx4 -FX"
export BUILDDIR=~/build
## psql
# 

## programs
## cleanup routes after vpn connect: more effort than its worth?
##
# alias my.route.fix="sudo route add default gw 192.168.1.1 dev br0"

alias my.iftop='sudo iftop -c ~xian/.iftoprc -n -i wlp61s0'
## prompt
autoload -U promptinit
promptinit

autoload -U colors && colors
##
#PS1="%{$fg[blue]%}%l %T %n@%m:%{$reset_color%}%{$fg[green]%}%~$%{$reset_color%}" # history.24Htime-user@host:workingdir$
PROMPT='%F{magenta}%D{%m.%d}%f %F{cyan}%T % %m:%f% %F{blue}%~$%f'


#########################################
# end xian config
#########################################

## mamba install: 
# https://github.com/conda-forge/miniforge
# curl -L -O "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-$(uname)-$(uname -m).sh"
# sh ./Miniforge[...].sh
####
# >>> mamba initialize >>>
# !! Contents within this block are managed by 'mamba shell init' !!
export MAMBA_EXE='/home/xian/miniforge3/bin/mamba';
export MAMBA_ROOT_PREFIX='/home/xian/miniforge3';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell zsh --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias mamba="$MAMBA_EXE"  # Fallback on help from mamba activate
fi
unset __mamba_setup
# <<< mamba initialize <<<

eval "$(mise activate zsh)"
export PATH="$HOME/.local/bin:$PATH"
### set alias to use signal-cli more easily [ set at 2026-07-08/16:25:02 ] 

    # alias for login a new device showing qrcode [ EXPECTS that qrencode is already installed ] 
alias signal-cli-login='signal-cli link -n "Linux Terminal for signal-cli" | tee >(xargs -L 1 qrencode -t utf8)' # Generates qrcode for device login. Generated QRCODE should be scanned from mobile SIGNAL app. 

    # alias for showing login device details
alias signal-cli-status='signal-cli listAccounts && signal-cli listDevices' # Shows status of logged in device and shows the mobile no which is used for signal-cli login && Shows device names which are associated with device login

## uga vpn
## disabled 2026-09
#alias my.vpn="sudo openconnect --no-dtls --authgroup='01 Default' -u cg79628 remote.uga.edu"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
