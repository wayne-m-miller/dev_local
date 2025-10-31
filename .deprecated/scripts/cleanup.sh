#!/usr/bin/env bash

# Apt cleanup.
apt-get clean
apt-get --yes autoremove --purge
rm -rf /var/lib/apt/lists/*

# Delete unneeded files.
rm -f /home/vagrant/*.sh

rm -rf /tmp/*

# Zero out the rest of the free space using dd, then delete the written file.
dd if=/dev/zero of=/EMPTY bs=1M
rm -f /EMPTY

# Add `sync` so Packer doesn't quit too early, before the large file is deleted.
sync
