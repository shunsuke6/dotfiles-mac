#!/usr/bin/env bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** rustup failed at line $1: $2 (exit ${exit_code}). *****" >&2
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf "${ESC}[1;31m%s${ESC}[m\n" "***** $1 NOT installed. *****" >&2
    exit 127
  fi
}

printf "${ESC}[1;36m%s${ESC}[m\n" '***** rustup updating... *****'

require_command rustup

rustup self update
rustup update
completion_dir="${HOME}/.zfunc"
mkdir -p "${completion_dir}"
rustup completions zsh >"${completion_dir}/_rustup"

printf "${ESC}[1;32m%s${ESC}[m\n" '***** rustup updated. *****.'
