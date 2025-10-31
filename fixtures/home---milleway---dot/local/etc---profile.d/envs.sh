#@IgnoreInspection BashAddShebang
# ~/.local/etc/profile.d/envs.sh
#   called by: ~/.bashrc
#
# Bash Environment Variables
#
#
echo "$( cd $(dirname ${BASH_SOURCE[0]}); pwd )/$(basename ${BASH_SOURCE[0]}) sourced"


# ENV_PATH defined in /etc/environment
PATH=${ENV_PATH}

# shell environments in share/bash_env.d 
export ENV_SHELL_PATH=${PATH}

# set ENV_SHELL_PATH and PATH so it includes user's private bin if it exists
[[ -d ${HOME}/.local/bin ]] && PATH=${HOME}'/.local/bin:'${PATH}

# set PATH so it includes user's private bin if it exists
[[ -d ${HOME}/bin ]] && PATH=${HOME}'/bin:'${PATH}

PATH='.:'${PATH}

export PATH
