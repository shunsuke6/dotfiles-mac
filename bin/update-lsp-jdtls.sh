#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update jdtls

require_command tar
require_command wget

lsp_dir="${HOME}/dev/lsp"
target_dir="${lsp_dir}/jdtls"

ensure_directory "${lsp_dir}"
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

log_success 'jdtls updated.'
