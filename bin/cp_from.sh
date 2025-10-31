#!/usr/bin/env bash
#
# Dev Env Ubuntu Desktop Copy From Script
#
# IMPORTANT: Prefixed dots removed in repo to ensure git ignored folders/files can be tracked
#

# Script required predefined variables
script_name='Dev Env Ubuntu Desktop Copy From Script'
script_pname=$( cd $( dirname ${0} ) && pwd )
if [[ -z ${script_pname} || "${script_pname}" == '' ]] ; then
  printf '%b: aborted, var script_pname N/A' "${script_name}"
  exit 1
fi

# Required predefined variables
wrkspc_pname=$( cd ${script_pname}/.. && pwd )
lib_pname=$( cd ${script_pname}/lib && pwd )

# Enhanced library bash script options
source ${lib_pname}/bash_opts.sh

# Shared script libraries
source ${lib_pname}/cp_vars.sh

# Script variables
fixtures_pname=${wrkspc_pname}/fixtures
fixt_home_pname=${fixtures_pname}/home---milleway---.

home_pname=${HOME}
home_local_etc_prof_pname=${home_pname}/.local/


# Copy from Home configs
#   dot file names
#
cp_from_home() {

  printf 'Home configs, %b\n' "${home_pname}"

  local fnames=(
    'bash_profile'
    'bashrc'
    'git-api-credentials'
    'git-credentials'
    'gitconfig'
    'gitignore-global'
    'npmrc'
    'profile'
    'rvmrc'
    'yarnrc'
  )
  for fname in "${fnames[@]}"; do
    local fpname="${home_pname}/.${fname}"
    local fixt_fpname="${fixt_home_pname}/${fname}"
    cp ${fpname} ${fixt_fpname}
  done
}


# Copy from Home HPID configs
#   dot folder name
#
cp_from_home_hpid() {

  printf 'Home hpid configs, %b\n' "${home_pname}/.hpid"

  local fixt_home_hpid=${fixt_home_pname}/hpid

  #   first remove everything
  rm -rf ${fixt_home_hpid}

  #   copy everything
  cp -Rf \
    ${home_pname}/.hpid \
    ${fixt_home_hpid}
}


# Copy from Home local configs
#   dot folder name
#
cp_from_home_local() {

  printf 'Home local configs, %b\n' "${home_pname}/.local"

  local fixt_home_local_bin_pname=${fixt_home_pname}/local/bin
  local fixt_home_local_etc_prof_pname=${fixt_home_pname}/local/etc---profile.d
  local fixt_home_local_share_benvd_pname=${fixt_home_pname}/local/share---bash_env.d

  #   first remove all shell scripts
  find ${fixt_home_local_bin_pname} -type f -name '*' -delete
  find ${fixt_home_local_etc_prof_pname} -type f -name '*.sh' -delete
  find ${fixt_home_local_share_benvd_pname} -type f -name '*-shell' -delete

  #   copy all wrapper shell scripts
  cd ${home_pname}/.local/bin
  for sh_fname in $(find ./ -type f -name '*' -print) ; do
    cp -r \
      ${home_pname}/.local/bin/${sh_fname} \
      ${fixt_home_local_bin_pname}/${sh_fname}
  done

  #   copy all profile shell scripts
  cd ${home_pname}/.local/etc/profile.d
  for sh_fname in $(find ./ -type f -name '*.sh' -print) ; do
    cp -r \
      ${home_pname}/.local/etc/profile.d/${sh_fname} \
      ${fixt_home_local_etc_prof_pname}/${sh_fname}
  done

  #   copy all bash environment shells
  cd ${home_pname}/.local/share/bash_env.d
  for benvd_fname in $(find ./ -type f -name '*-shell' -print) ; do
    cp -r \
      ${home_pname}/.local/share/bash_env.d/${benvd_fname} \
      ${fixt_home_local_share_benvd_pname}/${benvd_fname}
  done
}


# Copy from Home Maven configs
#   dot folder name
#
cp_from_home_mvn() {

  printf 'Home Maven configs, %b\n' "${home_pname}/.m2"
  local fnames=(
    'mvn_settings.xml'
    'settings.xml'
    'settings-security.xml'
  )
  for fname in "${fnames[@]}"; do
    local fpname="${home_pname}/.m2/${fname}"
    local fixt_fpname="${fixt_home_pname}/m2/${fname}"
    cp ${fpname} ${fixt_fpname}
  done
}


# Copy from Home SSH configs
#   dot folder name
#
cp_from_home_ssh() {

  printf 'Home ssh configs, %b\n' "${home_pname}/.ssh"
  local fnames=(
    'authorized_keys'
    'config'
    'config.pw'
    'id_rsa'
    'id_rsa.pub'
    'known_hosts'
  )
  for fname in "${fnames[@]}"; do
    local fpname="${home_pname}/.ssh/${fname}"
    local fixt_fpname="${fixt_home_pname}/ssh/${fname}"
    cp ${fpname} ${fixt_fpname}
  done
}


# Main
#
main () {

  # terminal screen
  clear
  reset

  # set cwd to repository path
  cd "${wrkspc_pname}"

  printf '%b\n' '-----------------------------------------------------'
  printf '%b\n' "${script_name}"
  printf '%b\n' '-----------------------------------------------------'
  printf '\n'
  printf 'CWD: %b\n' "${PWD}"
  printf '\n'

  cp_from_home
  cp_from_home_hpid
  cp_from_home_local
  cp_from_home_mvn
  cp_from_home_ssh
}


main
