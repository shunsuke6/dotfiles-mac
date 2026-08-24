#!/usr/bin/env bash

set -Eeuo pipefail

ESC=$(printf '\033')

handle_error() {
  local exit_code=$?
  printf "${ESC}[1;31m%s${ESC}[m\n" "***** jdtls failed at line $1: $2 (exit ${exit_code}). *****" >&2
  exit "${exit_code}"
}
trap 'handle_error "${LINENO}" "${BASH_COMMAND}"' ERR

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf "${ESC}[1;31m%s${ESC}[m\n" "***** $1 NOT installed. *****" >&2
    exit 127
  fi
}

printf "${ESC}[1;36m%s${ESC}[m\n" '***** jdtls updating... *****'

require_command tar
require_command wget

lsp_dir="${HOME}/dev/lsp"
target_dir="${lsp_dir}/jdtls"

mkdir -p "${lsp_dir}"
staging_dir=$(mktemp -d "${lsp_dir}/.jdtls.XXXXXX")
backup_dir=

cleanup() {
  rm -rf -- "${staging_dir}" || true
  if [[ -n ${backup_dir} && -d ${backup_dir} && ! -e ${target_dir} ]]; then
    mv -- "${backup_dir}" "${target_dir}" || true
  fi
}
trap cleanup EXIT

archive_file="${staging_dir}/jdtls.tar.gz"
wget https://download.eclipse.org/jdtls/snapshots/jdt-language-server-latest.tar.gz -O "${archive_file}"
tar -zxf "${archive_file}" -C "${staging_dir}"
rm -- "${archive_file}"

if [[ -e ${target_dir} || -L ${target_dir} ]]; then
  backup_dir=$(mktemp -d "${lsp_dir}/.jdtls-backup.XXXXXX")
  rmdir -- "${backup_dir}"
  mv -- "${target_dir}" "${backup_dir}"
fi

mv -- "${staging_dir}" "${target_dir}"

if [[ -n ${backup_dir} ]]; then
  rm -rf -- "${backup_dir}"
  backup_dir=
fi
trap - EXIT

printf "${ESC}[1;32m%s${ESC}[m\n" '***** jdtls updated. *****.'
