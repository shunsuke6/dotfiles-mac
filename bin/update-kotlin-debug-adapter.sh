#!/usr/bin/env bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** kotlin-debug-adapter failed at line $1: $2 (exit ${exit_code}). *****" >&2
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf "${ESC}[1;31m%s${ESC}[m\n" "***** $1 NOT installed. *****" >&2
    exit 127
  fi
}

printf "${ESC}[1;36m%s${ESC}[m\n" '***** kotlin-debug-adapter updating... *****'

require_command git
require_command java
require_command npm

repo_root="${HOME}/dev/vscode"
repo_dir="${repo_root}/kotlin-debug-adapter"
repo_url=https://github.com/fwcd/kotlin-debug-adapter.git

if [[ ! -d ${repo_root} ]]; then
  mkdir -p "${repo_root}"
fi

if [[ ! -e ${repo_dir} ]]; then
  git clone "${repo_url}" "${repo_dir}"
fi

origin_url=$(git -C "${repo_dir}" remote get-url origin 2>/dev/null || true)
if [[ ! -d ${repo_dir}/.git || ${origin_url} != "${repo_url}" ]]; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** kotlin-debug-adapter is NOT the expected git repository. *****' >&2
  exit 4
fi

cd "${repo_dir}"
git pull --ff-only
./gradlew :adapter:installDist

printf "${ESC}[1;32m%s${ESC}[m\n" '***** kotlin-debug-adapter updated. *****.'
