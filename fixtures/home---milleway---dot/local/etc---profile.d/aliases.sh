#@IgnoreInspection BashAddShebang
# ~/.local/etc/profile.d/aliases.sh: called by: ~/.bashrc
#
# Bash Aliases
#
#
echo "$( cd $(dirname ${BASH_SOURCE[0]}); pwd )/$(basename ${BASH_SOURCE[0]}) sourced"


# color support of ls and also add handy aliases
#
if [ "${color_prompt}" == 'yes' ]; then
  if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
  fi
  
  alias ls='ls --color=auto --show-control-chars'
  alias ll='ls -alF --color=auto --show-control-chars'
  alias la='ls -A --color=auto --show-control-chars'
  alias l='ls -CF --color=auto --show-control-chars'

  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
else
  # ls aliases
  alias ll='ls -alF'
  alias la='ls -A'
  alias l='ls -CF'
fi


# app environment shells
#
alias -- env_ansible='source ~/.local/share/bash_env.d/ansible2.8_python3.7-shell'
alias -- env_authly='source ~/.aws/credentials.env'
alias -- env_aws='source ~/.local/share/bash_env.d/aws_python3.9-shell'

alias -- env_chef='source ~/.local/share/bash_env.d/chef-shell'
alias -- env_dc='source ~/.local/share/bash_env.d/docker-compose_python3.7-shell'
alias -- env_docker-compose='source ~/.local/share/bash_env.d/docker-compose_go-shell'
alias -- env_java8='source ~/.local/share/bash_env.d/java_openjdk8-shell'
alias -- env_java11='source ~/.local/share/bash_env.d/java_openjdk11-shell'
alias -- env_java17='source ~/.local/share/bash_env.d/java_openjdk17-shell'
alias -- env_nodejs='source ~/.local/share/bash_env.d/nodejs-shell'
alias -- env_rvm='source ~/.local/share/bash_env.d/rvm-shell'
alias -- env_terra='source ~/.local/share/bash_env.d/terra-shell'
#   force java17
source ~/.local/share/bash_env.d/java_openjdk17-shell


# cd - cwp project homes
#
alias -- cd_d='cd ~/Projects/dev/src'
alias -- cd_dev='cd ~/Projects/dev/src'


# remote cmds
#
#
scp_cmd='/usr/bin/scp '
ssh_cmd='/usr/bin/ssh '
ssh_pw='/usr/bin/sshpass -P '"'"'Password:'"'"' -f ~/.ssh/config.pw '


# ssh <biz acronym> <app abrev>
# - key pair
#   ``` 
#   alias -- ssh_<app abrev>_<d|c|p>="${ssh_cmd}"' \
#     -F ~/.<biz acronym>/ssh/<app abrev>/<dev|cd|prd>_<user>_key-pair.config'
#   ``` 
#
# - password
#   ``` 
#   alias -- ssh_<app abrev>_<d|c|p>_<user abrev>="${ssh_cmd}"' \
#     -F ~/.<biz acronym>/ssh/<app abrev>/<dev|cd|prd>_<user>_<key-pair|usr-passwd>.config'
#   ``` 


# scp <biz acronym> <app abrev>
# - key pair
#   ``` 
#   alias -- ssh_<app abrev>_<d|c|p>="${ssh_cmd}"' \
#     -F ~/.<biz acronym>/ssh/<app abrev>/<dev|cd|prd>_<user>_key-pair.config'
#   ``` 
#
# - password
#   ``` 
#   alias -- ssh_<app abrev>_<d|c|p>_<user abrev>="${ssh_cmd}"' \
#     -F ~/.<biz acronym>/ssh/<app abrev>/<dev|cd|prd>_<user>_<key-pair|usr-passwd>.config'
#   ``` 
