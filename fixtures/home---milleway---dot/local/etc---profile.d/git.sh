#@IgnoreInspection BashAddShebang
# ~/.local/etc/profile.d/git.sh: called from ~/.bashrc
#
# Git Bash Settings
#
#
echo "$( cd $(dirname ${BASH_SOURCE[0]}); pwd )/$(basename ${BASH_SOURCE[0]}) sourced"


# prompt
#

#   repo status
#     <  : behind 
#     >  : ahead
#     <> : diverged
#     =  : identical
GIT_PS1_SHOWDIRTYSTATE='y'
GIT_PS1_SHOWSTASHSTATE='y'
GIT_PS1_SHOWUNTRACKEDFILES='y'
GIT_PS1_DESCRIBE_STYLE='contains'
GIT_PS1_SHOWUPSTREAM='auto'

#   definition
PS1=$PS1'$(__git_ps1 " (%s)")'

