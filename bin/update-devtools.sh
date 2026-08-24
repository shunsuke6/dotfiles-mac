#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"

run_updates "${script_dir}" \
  update-mise.sh \
  update-ghcup.sh \
  update-rustup.sh \
  update-vscode.sh \
  update-lsp.sh
