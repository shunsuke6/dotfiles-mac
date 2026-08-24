#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update rustup

require_command rustup

rustup self update
rustup update
completion_dir="${HOME}/.zfunc"
ensure_directory "${completion_dir}"
rustup completions zsh >"${completion_dir}/_rustup"

log_success 'rustup updated.'
