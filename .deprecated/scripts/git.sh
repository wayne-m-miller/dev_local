#!/usr/bin/env bash
set -e

# Apt packages
#
export DEBIAN_FRONTEND=noninteractive
apt-get --yes install \
  git \
  git-crypt \
  git-man

cat > /home/vagrant/.gitconfig <<EOF
[alias]
  s = status -s
  lg = log --oneline --decorate --graph --all

[color]
  ui = auto

[push]
  default = simple

[core]
  autocrlf = input

[user]
  name = wayne.m.miller
  email = wayne.m.miller@hp.com

[credential]
  helper = store

# ssh
# [url "git@github.azc.ext.hp.com:"]
#   insteadOf = https://github.azc.ext.hp.com/
# [url "git@github.com:"]
#   insteadOf = https://github.com/

# https
[url "https://github.azc.ext.hp.com/"]
  insteadOf = git@github.azc.ext.hp.com:
[url "https://github.com/"]
  insteadOf = git@github.com:

[remote "origin"]
  fetch = +refs/pull/*/head:refs/remotes/origin/pr/*
EOF

cat > /home/vagrant/.git-credentials <<EOF
https://wayne-m-miller:5228096f5054c450adeb6a6469bb1d0a90b7ef43@github.azc.ext.hp.com
EOF

chown -R vagrant:vagrant \
  /home/vagrant/.gitconfig \
  /home/vagrant/.git-credentials

