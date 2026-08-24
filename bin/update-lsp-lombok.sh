#!/bin/bash

ESC=$(printf '\033')
printf "${ESC}[1;36m%s${ESC}[m\n" '***** lombok updating... *****'

target_dir="${HOME}/dev/lsp/lombok"
mkdir -p "${target_dir}" || {
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** ~/dev/lsp/lombok could NOT be created. *****'
  exit 1
}

temp_file=$(mktemp "${target_dir}/.lombok.jar.XXXXXX") || {
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** lombok temporary file could NOT be created. *****'
  exit 2
}
trap 'rm -f -- "${temp_file}"' EXIT

if ! wget https://projectlombok.org/downloads/lombok.jar -O "${temp_file}" ||
  ! mv -- "${temp_file}" "${target_dir}/lombok.jar"; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** lombok update failed. *****'
  exit 3
fi
trap - EXIT

printf "${ESC}[1;32m%s${ESC}[m\n" '***** lombok updated. *****.'
