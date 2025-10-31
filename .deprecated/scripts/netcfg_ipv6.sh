#!/usr/bin/env bash
set -e

export PATH='/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin'

cat <<'EOF' > /etc/modprobe.d/blacklist-ipv6.conf
options ipv6 disable=1
alias net-pf-10 off
alias ipv6 off
install ipv6 /bin/true
blacklist ipv6
EOF

cat <<'EOF' > /etc/sysctl.d/90-disable-ipv6.conf
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
net.ipv6.conf.lo.disable_ipv6 = 1
EOF

chown root: /etc/modprobe.d/blacklist-ipv6.conf \
            /etc/sysctl.d/10-disable-ipv6.conf

chmod 644 /etc/modprobe.d/blacklist-ipv6.conf \
          /etc/sysctl.d/10-disable-ipv6.conf

if [[ -f /etc/netconfig ]]; then
    sed -i -e \
        '/^\(udp\|tcp\)6/ d' \
        /etc/netconfig
fi

