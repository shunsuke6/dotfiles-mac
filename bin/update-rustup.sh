#!/bin/bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** rustup failed at line $1: $2 (exit ${exit_code}). *****"
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

printf "${ESC}[1;36m%s${ESC}[m\n" '***** rustup updating... *****'

if ! command -v rustup 1>/dev/null 2>&1; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** rustup NOT installed. *****'
  exit 1
fi

rustup self update
rustup update
rustup completions zsh >~/.zfunc/_rustup

printf "${ESC}[1;32m%s${ESC}[m\n" '***** rustup updated. *****.'
