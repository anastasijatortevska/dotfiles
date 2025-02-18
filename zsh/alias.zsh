# Author: Martin Ristovski
#         http://ristovski.xyz

alias cp='cp -vi'                                               # Confirm before overwriting something
alias mv='mv -vi'                                               # 
alias rm='rm -vi'                                               #
alias ln='ln -vi'                                               #
alias df='df -h'                                                # Human-readable sizes
alias free='free -mt'                                           # Show sizes in MB
alias wget='wget -c'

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
