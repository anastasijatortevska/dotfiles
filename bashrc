##################################################################
#                                                                #
#                         MISCELLANEOUS                          #
#                                                                #
##################################################################

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# History control
HISTCONTROL=ignoreboth # don't put duplicate lines or lines starting with space in the history.
shopt -s histappend    # append to the history file, don't overwrite it
HISTSIZE=1000          # history length
HISTFILESIZE=2000      # history length

[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)" # make less more friendly for non-text input files, see lesspipe(1)

export PS1="> \[$(tput bold)\]\[$(tput sgr0)\]\[\033[38;5;202m\]\W\[$(tput sgr0)\]\[$(tput sgr0)\]\[\033[38;5;15m\] \\$ \[$(tput sgr0)\]" #Bash prompt

# enable programmable completion features
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Add an "alert" alias for long running commands
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Add colors to man
export MANROFFOPT='-c'
export LESS_TERMCAP_mb=$(tput bold; tput setaf 2)
export LESS_TERMCAP_md=$(tput bold; tput setaf 6)
export LESS_TERMCAP_me=$(tput sgr0)
export LESS_TERMCAP_so=$(tput bold; tput setaf 3; tput setab 4)
export LESS_TERMCAP_se=$(tput rmso; tput sgr0)
export LESS_TERMCAP_us=$(tput smul; tput bold; tput setaf 7)
export LESS_TERMCAP_ue=$(tput rmul; tput sgr0)
export LESS_TERMCAP_mr=$(tput rev)
export LESS_TERMCAP_mh=$(tput dim)

shopt -s autocd #Allows you to cd into directory merely by typing the directory name.
shopt -s checkwinsize # update LINES and COLUMNS after each command based on window size
shopt -s cdspell
shopt -s cmdhist
shopt -s dotglob

set -o vi

##################################################################
#                                                                #
#                            ALIASES                             #
#                                                                #
##################################################################

alias rm='rm -vi'
alias cp='cp -vi'
alias mv='mv -vi'
alias ln='ln -vi'
alias wget='wget -c'
alias df='df -h'
alias free='free -mt'

alias ll='ls -alF --color=auto --group-directories-first'
alias la='ls -A --color=auto --group-directories-first'
alias l='ls -F --color=auto --group-directories-first'
alias ls='ls -F --color=auto --group-directories-first'

alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias grep='grep --color=auto'

alias diff='colordiff'
alias tree='tree -C'

alias bc='bc -l'
alias mkdir='mkdir -pv'
alias mount='mount | column -t'

alias saa='sudo apt-add-repository'
alias sai='sudo apt install'
alias sau='sudo apt update && apt list --upgradable'
alias saug='sudo apt upgrade'

alias myip='curl http://ipecho.net/plain; echo'
alias weather-skopje='curl wttr.in/skopje'
alias weather-kamenica='curl http://wttr.in/makedonska+kamenica'

alias yt="youtube-dl -ic -f 'bestvideo[height<=1080]+bestaudio/best[height<=1080]'"
alias yta="youtube-dl -xic -f 'bestvideo[height<=1080]+bestaudio/best[height<=1080]'"

##################################################################
#                                                                #
#                           FUNCTIONS                            #
#                                                                #
##################################################################

#netinfo - shows network information for your system
netinfo() {
echo "--------------- Network Information ---------------"
/sbin/ifconfig | awk /'inet addr/ {print $2}'
/sbin/ifconfig | awk /'Bcast/ {print $3}'
/sbin/ifconfig | awk /'inet addr/ {print $4}'
/sbin/ifconfig | awk /'HWaddr/ {print $4,$5}'
myip=`lynx -dump -hiddenlinks=ignore -nolist http://checkip.dyndns.org:8245/ | sed '/^$/d; s/^[ ]*//g; s/[ ]*$//g' `
echo "${myip}"
echo "---------------------------------------------------"
}

#extract - extracts archive files
function extract() {
 if [ -z "$1" ]; then
    # display usage if no parameters given
    echo "Usage: extract <path/file_name>.<zip|rar|bz2|gz|tar|tbz2|tgz|Z|7z|xz|ex|tar.bz2|tar.gz|tar.xz>"
    echo "       extract <path/file_name_1.ext> [path/file_name_2.ext] [path/file_name_3.ext]"
    return 1
 else
    for n in $@
    do
      if [ -f "$n" ] ; then
          case "${n%,}" in
            *.tar.bz2|*.tar.gz|*.tar.xz|*.tbz2|*.tgz|*.txz|*.tar) 
                         tar xvf "$n"       ;;
            *.lzma)      unlzma ./"$n"      ;;
            *.bz2)       bunzip2 ./"$n"     ;;
            *.rar)       unrar x -ad ./"$n" ;;
            *.gz)        gunzip ./"$n"      ;;
            *.zip)       unzip ./"$n"       ;;
            *.z)         uncompress ./"$n"  ;;
            *.7z|*.arj|*.cab|*.chm|*.deb|*.dmg|*.iso|*.lzh|*.msi|*.rpm|*.udf|*.wim|*.xar)
                         7z x ./"$n"        ;;
            *.xz)        unxz ./"$n"        ;;
            *.exe)       cabextract ./"$n"  ;;
            *)
                         echo "extract: '$n' - unknown archive method"
                         return 1
                         ;;
          esac
      else
          echo "'$n' - file does not exist"
          return 1
      fi
    done
fi
}

#quicker syntax for git
function g() {
    git add --all;
    git commit -m "$1";
    git push origin master;
}

source /etc/profile.d/undistract-me.sh

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/martin/.vimpkg/bin
