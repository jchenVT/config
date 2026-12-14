# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="/home/joseph/.oh-my-zsh"

source $ZSH/oh-my-zsh.sh

# User configuration
export PATH=$PATH:~/.cargo/bin/


#setting the editor"
export VISUAL=vim
export EDITOR="$VISUAL"

####################################################################
# ALIASES
alias vi=vim
#thefuck alias
eval $(thefuck --alias)
#cd aliases
alias cddwn='cd ~/Downloads'
alias cddoc='cd ~/Documents'
alias cdr='cd ~/repos'
# ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'


[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# Set ripgrep as the default command for fzf
source <(fzf --zsh)

. "$HOME/.local/bin/env"

eval "$(starship init zsh)"
