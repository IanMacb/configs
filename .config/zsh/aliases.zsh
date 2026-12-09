#cfg management
alias cfg='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
alias cfga='cfg add -u'
alias cfgc='cfg commit -m'
alias cfgac='cfg add -u && cfg commit -m'
alias cfgp='cfg push'
alias cfgpp='cfg push && cfg pull'

#built in stuff i use alot
alias l='ls -Alhv --color=auto --group-directories-first'
alias g='grep --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn}'
alias c='cat'

#advanced cp/mv
alias cp='cpg -g'
alias mv='mvg -g'

#pacman stuff
alias pcs='sudo pacman -S'
alias pcss='pacman -Ss'
alias pcsyu='sudo pacman -Syu'

#update
alias updt='sudo pacman -Syu && yay && hyprpm update && ya pkg upgrade && tldr --update'

#git stuff
#alias ga.='git add .'
#alias gcm='git commit -m'
#alias gpp='git push && git pull'
