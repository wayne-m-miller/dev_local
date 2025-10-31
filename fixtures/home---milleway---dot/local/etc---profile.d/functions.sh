#@IgnoreInspection BashAddShebang
# ~/.local/etc/profile.d/functions.sh
#   called by: ~/.bashrc
#
# Bash Functions
#
#    name () {
#      compound-command [ redirections ]
#    }
#
#
echo "$( cd $(dirname ${BASH_SOURCE[0]}); pwd )/$(basename ${BASH_SOURCE[0]}) sourced"


# sed__escape
#   Quotes (escapes) the specified literal text for use in a regular expression
#     Basic special characters $.*[\]^
#     Extended special characters
#   Usage:   sed_value=$(sed__escape "${value}")
sed__escape() {
  local escaped=$(echo "${1}" | sed -e 's/\([[\/.*]\|\]\)/\\&/g')
  echo ${escaped}
}
export sed__escape


# grep
#   --files-with-matches (displays only filename)
grep_s () {
  /bin/grep --fixed-strings --recursive \
    --binary-files=without-match --files-with-matches \
    "${1}" './'
}
export grep_s

find_grep_s () {
  /usr/bin/find . -name "${1}" -type f -exec grep --fixed-strings --with-filename --line-number "${2}" '{}' +
}
export find_grep_s

find_sed_r () {
  search=$(sed__escape "${2}")
  replace=$(sed__escape "${3}")
  /usr/bin/find './' -name "${1}" -type f -exec sed -i 's/'"${search}"'/'"${replace}"'/g' '{}' +
}
export find_sed_r

find_sed_d () {
  search=$(sed__escape "${2}")
  /usr/bin/find './' -name "${1}" -type f -exec sed -i '/'"${search}"'/d' '{}' +
}
export find_sed_d

grep_l () {
  /bin/grep --extended-regexp --recursive --binary-files=without-match --only-matching "${1}" './*' './.*'
}
export grep_l

grep_f () {
  /bin/grep --extended-regexp --recursive --binary-files=without-match --files-with-matches "${1}" './*' './.*'
}
export grep_f

find_grep_e () {
  /usr/bin/find . -name "${1}" -type f -exec \
    grep --extended-regexp --binary-files=without-match --with-filename --line-number "${2}" '{}' +
}
export find_grep_e

find_grep_e_all () {
  /usr/bin/find . -type f -exec \
    grep --extended-regexp --binary-files=without-match --with-filename --line-number "${1}" '{}' +
}
export find_grep_e_all

find_grep_s_all () {
  /usr/bin/find . -type f -exec grep --fixed-strings --with-filename --line-number "${1}" '{}' +
}
export find_grep_s_all

