#!/usr/bin/env bash
set -e

# URL escape codes
#   /     %5C
#   :     %3A
proxy_user=AUTH%5Cmilleway
proxy_passwd=get1Down!333
#user:password@your-proxy-ip-address:port

proxy_login=${proxy_user}':'${proxy_passwd}

#   TODO: Proxy hardcoded
http_proxy='http://'${proxy_user}'@web-proxy.corp.hp.com:8080'
https_proxy=${http_proxy}
no_proxy=127.0.0.1,localhost,127.0.0.0/8,10.0.0.0/8,192.168.0.0/16,15.0.0.0/9,16.192.0.0/10,172.16.0.0/12,192.56.0.0/16



# Installing and configuring Kubernetes kubectl:
# -------------------------------------------------------------------------
#K8S_VERSION=$(curl -s -k https://storage.googleapis.com/kubernetes-release/release/stable.txt)

#curl -s -k -L -o /usr/local/bin/kubectl https://storage.googleapis.com/kubernetes-release/release/${K8S_VERSION}/bin/linux/amd64/kubectl
#chmod 0755 /usr/local/bin/kubectl

# Installing and configuring Kubernetes Federation kubefed:
# -------------------------------------------------------------------------
#curl -s -k -L -o /usr/local/bin/kubefed https://storage.googleapis.com/kubernetes-release/release/${K8S_VERSION}/bin/linux/amd64/kubefed
#chmod 0755 /usr/local/bin/kubefed


# Installing and configuring Kubernetes Ops kops:
# -------------------------------------------------------------------------
#KOPS_VERSION=$(curl -s -I https://github.com/kubernetes/kops/releases/latest | grep Location | awk -F "/" '{print $NF}' | head -c -2)
#curl -s -k -L -o /usr/local/bin/kops https://github.com/kubernetes/kops/releases/download/${KOPS_VERSION}/kops-linux-amd64
#chmod 0755 /usr/local/bin/kops
