#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"

run_updates "${script_dir}" \
  update-lsp-jdtls.sh \
  update-lsp-lombok.sh
