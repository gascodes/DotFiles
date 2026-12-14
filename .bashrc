#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'


PS1='${debian_chroot:+($debian_chroot)}\u@\h \w \$ '



if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Prompt aleatorio
if [ -f ~/.bash_prompts ]; then
    source ~/.bash_prompts
fi


# Autocompletar 
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

