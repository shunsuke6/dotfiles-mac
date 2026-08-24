#!/bin/bash

ESC=$(printf '\033')
printf "${ESC}[1;36m%s${ESC}[m\n" '***** jdtls updating... *****'

lsp_dir="${HOME}/dev/lsp"
target_dir="${lsp_dir}/jdtls"

mkdir -p "${lsp_dir}" || {
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** ~/dev/lsp could NOT be created. *****'
  exit 1
}

staging_dir=$(mktemp -d "${lsp_dir}/.jdtls.XXXXXX") || {
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** jdtls staging directory could NOT be created. *****'
  exit 2
}
backup_dir=

cleanup() {
  rm -rf -- "${staging_dir}"
  if [[ -n ${backup_dir} && -d ${backup_dir} && ! -e ${target_dir} ]]; then
    mv -- "${backup_dir}" "${target_dir}"
  fi
}
trap cleanup EXIT

archive_file="${staging_dir}/jdtls.tar.gz"
if ! wget https://download.eclipse.org/jdtls/snapshots/jdt-language-server-latest.tar.gz -O "${archive_file}" ||
  ! tar -zxf "${archive_file}" -C "${staging_dir}" ||
  ! rm -- "${archive_file}"; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** jdtls update failed. *****'
  exit 3
fi

if [[ -e ${target_dir} || -L ${target_dir} ]]; then
  backup_dir=$(mktemp -d "${lsp_dir}/.jdtls-backup.XXXXXX") || {
    printf "${ESC}[1;31m%s${ESC}[m\n" '***** jdtls backup path could NOT be created. *****'
    exit 3
  }
  rmdir -- "${backup_dir}"
  mv -- "${target_dir}" "${backup_dir}"
fi

if ! mv -- "${staging_dir}" "${target_dir}"; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** jdtls update failed. *****'
  exit 3
fi

if [[ -n ${backup_dir} ]]; then
  rm -rf -- "${backup_dir}"
  backup_dir=
fi
trap - EXIT

printf "${ESC}[1;32m%s${ESC}[m\n" '***** jdtls updated. *****.'
