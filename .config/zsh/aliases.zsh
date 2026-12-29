#update
alias updt='$HOME/.local/bin/updt.sh'

#pacman stuff
alias pcs='sudo pacman -S'
alias pcss='pacman -Ss'
alias pcsyu='sudo pacman -Syu'

#advanced cp/mv
alias cp='cpg -g'
alias mv='mvg -g'

#built in stuff i use alot
alias l='ls -Alhv --color=auto --group-directories-first'
alias g='grep --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn}'
alias c='cat'

#git stuff
alias ga='git add -u'
alias gc='git commit -m'
alias gac='git add -u && git commit -m'
alias gp='git push'
alias gpp='git push && git pull'
alias gs='git status'

#cfg management
alias cfg='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
alias cfga='cfg add -u'
alias cfgc='cfg commit -m'
alias cfgac='cfg add -u && cfg commit -m'
alias cfgp='cfg push'
alias cfgpp='cfg push && cfg pull'
alias cfgs='cfg status'
