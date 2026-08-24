#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update lombok

require_command wget

target_dir="${HOME}/dev/lsp/lombok"
ensure_directory "${target_dir}"

temp_file=$(mktemp "${target_dir}/.lombok.jar.XXXXXX")
trap 'rm -f -- "${temp_file}"' EXIT

wget https://projectlombok.org/downloads/lombok.jar -O "${temp_file}"
mv -- "${temp_file}" "${target_dir}/lombok.jar"
trap - EXIT

log_success 'lombok updated.'
