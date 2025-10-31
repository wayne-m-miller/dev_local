#!/usr/bin/env bash
set -e

# URL escape codes
#   /     %5C
#   :     %3A
proxy_user=AUTH%5Cmilleway
proxy_passwd=life!suX999
#user:password@your-proxy-ip-address:port

proxy_login=${proxy_user}':'${proxy_passwd}

#   TODO: Proxy hardcoded
http_proxy='http://'${proxy_user}'@web-proxy.corp.hp.com:8080'
https_proxy=${http_proxy}
no_proxy=127.0.0.1,localhost,milleway7,milleway7.auth.hpicorp.net,127.0.0.0/8,10.0.0.0/8,192.168.0.0/16,15.0.0.0/9,16.192.0.0/10,172.16.0.0/12,192.56.0.0/16


# Apt repos
#
/usr/bin/curl \
  --verbose \
  --location \
  --retry 10 \
  --retry-delay 10 \
  --silent \
  --show-error \
  --tlsv1.2 \
  --proxy ${https_proxy} \
  https://download.docker.com/linux/ubuntu/gpg | apt-key add -
add-apt-repository \
   "deb [arch=amd64] https://download.docker.com/linux/ubuntu \
   $(lsb_release -cs) \
   stable"

apt-get --yes update

