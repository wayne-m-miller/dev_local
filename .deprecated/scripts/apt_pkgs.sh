#!/usr/bin/env bash
set -e

# Apt packages
#
export DEBIAN_FRONTEND=noninteractive
apt-get --yes install \
  apg \
  gcc \
  jq \
  libc-dev \
  liberror-perl \
  libgpm2 \
  libffi-dev \
  libjq1 \
  libonig4 \
  openssl-dev \
  rsync \
  vim \
  vim-runtime

