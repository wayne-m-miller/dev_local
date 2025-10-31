#!/usr/bin/env bash
set -e

mkdir /tmp/virtualbox
mount -o loop /home/vagrant/VBoxGuestAdditions_$(cat /home/vagrant/.vbox_version).iso /tmp/virtualbox
sh /tmp/virtualbox/VBoxLinuxAdditions.run
umount /tmp/virtualbox
rmdir /tmp/virtualbox
rm /home/vagrant/*.iso

usermod --append --groups vboxsf vagrant

# TODO:
#   ll /media
#       sf_home_wayne_aws
#       sf_home_wayne_docker
#   user_name=wayne
#   user_gid=$(id -g) && \
#   user_uid=${UID}
#   user_home=${HOME}
#   # NOTE: must not specify the sf_ prefix
#   sudo mount -t vboxsf -o uid=${user_uid},gid=${user_gid} home_${user_name}_aws ${HOME}/.aws
#   sudo mount -t vboxsf -o uid=${user_uid},gid=${user_gid} home_${user_name}_docker /home/wayne/.docker

#   sudo mount -t vboxsf -o uid=1000,gid=1000 sf_home_wayne_aws /home/wayne/.aws
#   sudo mount -t vboxsf -o uid=${user_uid},gid=${user_gid} sf_home_${user_name}_docker /home/wayne/.docker


# - virtualbox mounts home_vagrant_shared filesystem
# ```bash
# $ ll /media/sf_home_vagrant_shared
# ```

# - map home_vagrant_share fs to vagrant user
# ```bash
# $ sudo mount -t vboxsf -o uid=$UID,gid=$(id -g) home_vagrant_shared ~/shared
# ```

# mount -t vboxsf -o uid=$UID,gid=$(id -g) sf_Shared ~/shared


sudo mount -t vboxsf -o uid=$UID,gid=$(id -g) home_vagrant_shared ~/shared
