#@IgnoreInspection BashAddShebang
# ~/.local/etc/profile.d/aliases.sh: called by: ~/.bashrc
#
# Bash Aliases - HP Inc
#
#
echo "$( cd $(dirname ${BASH_SOURCE[0]}); pwd )/$(basename ${BASH_SOURCE[0]}) sourced"


# remote cmds
#
#
export scp_cmd='/usr/bin/scp '
export sftp_cmd='/usr/bin/sftp '
export ssh_cmd='/usr/bin/ssh '
export ssh_usr_passwd='/usr/bin/sshpass -P '"'"'Password:'"'"' -f ~/.ssh/config.pw '


# app environment shells
#

#   aws
alias -- env_aws_u-c-e='source ~/.local/share/bash_env.d/aws_us-cd-e1_dev_python3.9-shell'
alias -- env_aws_u-c-w='source ~/.local/share/bash_env.d/aws_us-cd-w2_dev_python3.9-shell'
alias -- env_aws_u-p-e='source ~/.local/share/bash_env.d/aws_us-prod-e1_dev_python3.9-shell'
alias -- env_aws_u-p-w='source ~/.local/share/bash_env.d/aws_us-prod-w2_dev_python3.9-shell'

alias -- env_aws_u-c-e_d='source ~/.local/share/bash_env.d/aws_us-cd-e1_dev_python3.9-shell'
alias -- env_aws_u-c-w_d='source ~/.local/share/bash_env.d/aws_us-cd-w2_dev_python3.9-shell'
alias -- env_aws_u-p-e_d='source ~/.local/share/bash_env.d/aws_us-prod-e1_dev_python3.9-shell'
alias -- env_aws_u-p-w_d='source ~/.local/share/bash_env.d/aws_us-prod-w2_dev_python3.9-shell'

alias -- env_aws_u-c-e_r='source ~/.local/share/bash_env.d/aws_us-cd-e1_ro_python3.9-shell'
alias -- env_aws_u-c-w_r='source ~/.local/share/bash_env.d/aws_us-cd-w2_ro_python3.9-shell'
alias -- env_aws_u-p-e_r='source ~/.local/share/bash_env.d/aws_us-prod-e1_ro_python3.9-shell'
alias -- env_aws_u-p-w_r='source ~/.local/share/bash_env.d/aws_us-prod-w2_ro_python3.9-shell'

#   aws eks
alias -- env_aws-eks_r_u-d='source ~/.local/share/bash_env.d/aws-eks_rte_us-dev_python3.9-shell'

alias -- env_aws-eks_h_u-c='source ~/.local/share/bash_env.d/aws-eks_hpid_us-cd_python3.9-shell'

alias -- env_aws-eks_h_u-p='source ~/.local/share/bash_env.d/aws-eks_hpid_us-prod-w2_python3.9-shell'
alias -- env_aws-eks_h_u-p-e='source ~/.local/share/bash_env.d/aws-eks_hpid_us-prod-e1_python3.9-shell'
alias -- env_aws-eks_h_u-p-w='source ~/.local/share/bash_env.d/aws-eks_hpid_us-prod-w2_python3.9-shell'

alias -- env_aws-eks_m_u-c='source ~/.local/share/bash_env.d/aws-eks_mycreds_us-cd_python3.9-shell'

alias -- env_aws-eks_m_u-p='source ~/.local/share/bash_env.d/aws-eks_mycreds_us-prod-w2_python3.9-shell'
alias -- env_aws-eks_m_u-p-e='source ~/.local/share/bash_env.d/aws-eks_mycreds_us-prod-e1_python3.9-shell'
alias -- env_aws-eks_m_u-p-w='source ~/.local/share/bash_env.d/aws-eks_mycreds_us-prod-w2_python3.9-shell'

#   mycreds
alias -- env_ping='source ~/.local/share/bash_env.d/ping_python2.7-shell'
alias -- env_ping-pdsnap='source ~/.local/share/bash_env.d/ping-pdsnap_python2.7-shell'
alias -- env_vault='source ~/.local/share/bash_env.d/vault-shell'


# cd - project homes
#
alias -- cd_c='cd ~/Projects/codeway/src'
alias -- cd_h='cd ~/Projects/cwp-hpid/ping/src'
alias -- cd_h_b='cd ~/Projects/cwp-hpid/ping/src/.local/bin'
alias -- cd_h_p-dc='cd ~/Projects/cwp-hpid/ping/src/ping-docker-image/ping-docker-base/.ping/bin'
alias -- cd_h_gnb-dc='cd ~/Projects/cwp-hpid/ping/src/global-navbar-backend/.mycreds/bin'
alias -- cd_m='cd ~/Projects/cwp-hpid/ping/src'


#   ssh aws us east-1 and west-2
#
alias -- ssh_u-d="${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-dev_centos_key-pair.config'
alias -- ssh_u-d_ec2="${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-dev_ec2-user_key-pair.config'
alias -- ssh_u-d_wmm="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-dev_wayne-m-miller_usr-passwd.config'

alias -- ssh_u-c="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-cd_wayne-m-miller_usr-passwd.config'
alias -- ssh_u-c-d="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-cd-dev_centos_key-pair-2nd.config'
alias -- ssh_u-c-q="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-cd-qa_centos_key-pair-2nd.config'
alias -- ssh_u-c-s="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-cd-stg_centos_key-pair-2nd.config'
alias -- ssh_u-c_ec2="${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-cd_ec2-user_key-pair-w2-wayne-m-miller.config'

alias -- ssh_u-p="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-prod_centos_key-pair-2nd.config'
alias -- ssh_u-p_wmm="${ssh_usr_passwd}${ssh_cmd}"'-F ~/.hpid/ssh/aws/us-prod_wayne-m-miller_usr-passwd.config'


#   scp aws us east-1 and west-2
#
alias -- scp_u-d="${scp_cmd}"'-F ~/.hpid/ssh/aws/us-dev_centos_key-pair.config'
alias -- scp_u-c="${ssh_usr_passwd}${scp_cmd}"'-F ~/.hpid/ssh/aws/us-cd_wayne-m-miller_usr-passwd.config'
alias -- scp_u-c-d="${scp_cmd}"'-F ~/.hpid/ssh/aws/us-cd-dev_centos_key-pair-2nd.config'
alias -- scp_u-c-q="${scp_cmd}"'-F ~/.hpid/ssh/aws/us-cd-qa_centos_key-pair-2nd.config'
alias -- scp_u-c-s="${scp_cmd}"'-F ~/.hpid/ssh/aws/us-cd-stg_centos_key-pair-2nd.config'
alias -- scp_u-p="${scp_cmd}"'-F ~/.hpid/ssh/aws/us-prod_centos_key-pair-2nd.config'
alias -- scp_u-p_wmm="${ssh_usr_passwd}${scp_cmd}"'-F ~/.hpid/ssh/aws/us-prod_wayne-m-miller_usr-passwd.config'

#   ssh aws cn north-1 and northwest-1
#     NOTE: ec2 ssh daemon on port 80
alias -- ssh_c-d="${ssh_cmd}"'-4 -F ~/.hpid/ssh/aws/cn-dev_ec2-user_key-pair-wayne-m-miller.config'

#   remote file transfer aws cn north-1 and northwest-1
#     NOTE: ec2 ssh daemon on port 80
alias -- scp_c-d="${scp_cmd}"'-4 -F ~/.hpid/ssh/aws/cn-dev_ec2-user_key-pair-wayne-m-miller.config'
alias -- sftp_c-d="${sftp_cmd}"'-F ~/.hpid/ssh/aws/cn-dev_ec2-user_key-pair-wayne-m-miller.config'
