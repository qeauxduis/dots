# PATH configuration
export PATH="/home/ko/.local/bin:/home/ko/.cargo/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

# History configuration
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

# Sanity
bindkey -v

# Tab Completion
zstyle :compinstall filename '/home/ko/.zshrc'
autoload -Uz compinit
compinit

# Check if fastfetch is installed and not already running, then run it as greeting
if command -v fastfetch >/dev/null 2>&1; then
    if ! pgrep -x "fastfetch" >/dev/null; then
        fastfetch
    fi
fi

# Aliases: ls
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Aliases: Safety
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Aliases: Navigation
alias f='yazi'
alias ~='cd ~'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Aliases: System shortcuts
alias h='history'
alias j='jobs -l'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Aliases: File operations
alias mkdir='mkdir -pv'
alias df='df -h'
alias du='du -h'
alias free='free -h'

# Aliases: Process management
alias ps='ps auxf'
alias psg='ps aux | grep -v grep | grep -i -e VSZ -e'

# Aliases: Network
alias ping='ping -c 5'
alias ports='netstat -tulanp'

# Aliases: Git
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline'

#Function: ls after cd without intervention
function spy() {
    builtin cd "$@" && ls && cd /home/ko/
}

#Function: Twitch.tv
hasan() {
    streamlink -p /usr/bin/mpv twitch.tv/hasanabi best >/dev/null 2>&1 &
    twt -c hasanabi
}
esfand() {
    streamlink -p /usr/bin/mpv twitch.tv/esfandtv best >/dev/null 2>&1 &
    twt -c esfandtv
}
will() {
    streamlink -p /usr/bin/mpv twitch.tv/willneff best >/dev/null 2>&1 &
    twt -c willneff
}
caroline() {
    streamlink -p /usr/bin/mpv twitch.tv/carolinekwan best >/dev/null 2>&1 &
    twt -c carolinekwan
}
qt() {
    streamlink -p /usr/bin/mpv twitch.tv/qtcinderella best >/dev/null 2>&1 &
    twt -c qtcinderella
}
mousey() {
    streamlink -p /usr/bin/mpv twitch.tv/ironmouse best >/dev/null 2>&1 &
    twt -c ironmouse
}
NL() {
    streamlink -p /usr/bin/mpv twitch.tv/northernlion best >/dev/null 2>&1 &
    twt -c northernlion
}
squeex() {
    streamlink -p /usr/bin/mpv twitch.tv/squeex best >/dev/null 2>&1 &
    twt -c squeex
}

#Starship
eval "$(starship init zsh)"
