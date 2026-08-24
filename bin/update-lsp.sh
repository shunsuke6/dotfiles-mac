#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

failures=()

run_update() {
  local script_name=$1

  if ! "${script_dir}/${script_name}"; then
    failures+=("${script_name}")
  fi
}

run_update update-lsp-jdtls.sh
run_update update-lsp-lombok.sh

if ((${#failures[@]} > 0)); then
  printf 'The following updates failed: %s\n' "${failures[*]}" >&2
  exit 1
fi
