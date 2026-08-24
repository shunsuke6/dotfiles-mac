#!/bin/bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** ghcup failed at line $1: $2 (exit ${exit_code}). *****"
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

printf "${ESC}[1;36m%s${ESC}[m\n" '***** ghcup updating... *****'

if ! command -v ghcup 1>/dev/null 2>&1; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** ghcup NOT installed. *****'
  exit 1
fi

ghcup upgrade
ghcup install ghc latest
ghcup install hls latest
ghcup install stack latest

printf "${ESC}[1;32m%s${ESC}[m\n" '***** ghcup updated. *****.'
