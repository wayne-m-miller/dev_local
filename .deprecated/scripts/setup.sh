#!/usr/bin/env bash
set -e

# Add vagrant user to sudoers.
echo "vagrant ALL=(ALL:ALL) NOPASSWD:ALL" > /etc/sudoers.d/1000-vagrant

# Make ssh logins quicker
cat >> /etc/ssh/sshd_config <<EOS
UseDNS no
EOS


# Disable daily apt unattended updates.
echo 'APT::Periodic::Enable "0";' >> /etc/apt/apt.conf.d/10periodic


# Configure ntpd to use HP NTP server by default
sudo sed -i 's/^pool/# pool/g' /etc/ntp.conf
cat >> /etc/ntp.conf <<EOF
# /etc/ntp.conf, configuration for ntpd; see ntp.conf(5) for help

driftfile /var/lib/ntp/ntp.drift

# Enable this if you want statistics to be logged.
#statsdir /var/log/ntpstats/

statistics loopstats peerstats clockstats
filegen loopstats file loopstats type day enable
filegen peerstats file peerstats type day enable
filegen clockstats file clockstats type day enable

# Use hp ntp servers
#   see: https://hpwiki.int.hp.com/wiki/NTP_Servers_in_HP
#   see: https://www.pool.ntp.org/en/
pool ntp.hpicorp.net iburst
pool 0.ubuntu.pool.ntp.org iburst
pool 1.ubuntu.pool.ntp.org iburst
pool 2.ubuntu.pool.ntp.org iburst
pool 3.ubuntu.pool.ntp.org iburst

# Access control configuration; see /usr/share/doc/ntp-doc/html/accopt.html for
# details.  The web page <http://support.ntp.org/bin/view/Support/AccessRestrictions>
# might also be helpful.
#
# Note that "restrict" applies to both servers and clients, so a configuration
# that might be intended to block requests from certain clients could also end
# up blocking replies from your own upstream servers.

# By default, exchange time with everybody, but don't allow configuration.
restrict -4 default kod notrap nomodify nopeer noquery limited
restrict -6 default kod notrap nomodify nopeer noquery limited

# Local users may interrogate the ntp server more closely.
restrict 127.0.0.1
restrict ::1

# Needed for adding pool entries
restrict source notrap nomodify noquery

# Clients from this (example!) subnet have unlimited access, but only if
# cryptographically authenticated.
#restrict 192.168.123.0 mask 255.255.255.0 notrust


# If you want to provide time to your local subnet, change the next line.
# (Again, the address is an example only.)
#broadcast 192.168.123.255

# If you want to listen to time broadcasts on your local subnet, de-comment the
# next lines.  Please do this only if you trust everybody on the network!
#disable auth
#broadcastclient

#Changes recquired to use pps synchonisation as explained in documentation:
#http://www.ntp.org/ntpfaq/NTP-s-config-adv.htm#AEN3918

#server 127.127.8.1 mode 135 prefer    # Meinberg GPS167 with PPS
#fudge 127.127.8.1 time1 0.0042        # relative to PPS for my hardware

#server 127.127.22.1                   # ATOM(PPS)
#fudge 127.127.22.1 flag3 1            # enable PPS API

EOF

#   TODO: Proxy hardcoded, this still required
env_proxy_corp=web-proxy.corp.hp.com
env_proxy_port=8080

env_proxy=${env_proxy_host}:${env_proxy_port}
env_comma_cidr_no_proxy=127.0.0.1,localhost,milleway7,milleway7.auth.hpicorp.net,127.0.0.0/8,10.0.0.0/8,192.168.0.0/16,15.0.0.0/9,16.192.0.0/10,172.16.0.0/12,192.56.0.0/16


# PAM env
# pam_env_config_file=/etc/environment
echo 'http_proxy="http://'${env_proxy} >> ${pam_env_config_file}
echo 'https_proxy="http://'${env_proxy} >> ${pam_env_config_file}
echo 'ftp_proxy="ftp://'${env_proxy} >> ${pam_env_config_file}
echo 'no_proxy='${env_comma_cidr_no_proxy} >> ${pam_env_config_file}

