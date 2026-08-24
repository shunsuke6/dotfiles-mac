#!/bin/bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** lombok failed at line $1: $2 (exit ${exit_code}). *****"
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

printf "${ESC}[1;36m%s${ESC}[m\n" '***** lombok updating... *****'

target_dir="${HOME}/dev/lsp/lombok"
mkdir -p "${target_dir}"

temp_file=$(mktemp "${target_dir}/.lombok.jar.XXXXXX")
trap 'rm -f -- "${temp_file}"' EXIT

wget https://projectlombok.org/downloads/lombok.jar -O "${temp_file}"
mv -- "${temp_file}" "${target_dir}/lombok.jar"
trap - EXIT

printf "${ESC}[1;32m%s${ESC}[m\n" '***** lombok updated. *****.'
