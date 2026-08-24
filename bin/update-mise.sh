#!/usr/bin/env bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** mise failed at line $1: $2 (exit ${exit_code}). *****" >&2
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf "${ESC}[1;31m%s${ESC}[m\n" "***** $1 NOT installed. *****" >&2
    exit 127
  fi
}

printf "${ESC}[1;36m%s${ESC}[m\n" '***** mise tools updating... *****'

require_command mise

mise self-update -y
mise install
mise upgrade

if command -v uv >/dev/null 2>&1; then
  mkdir -p "${HOME}/.zfunc"
  uv_completion=$(uv generate-shell-completion zsh)
  printf '%s\n' "${uv_completion}" >"${HOME}/.zfunc/_uv"
fi

printf "${ESC}[1;32m%s${ESC}[m\n" '***** mise tools updated. *****'
