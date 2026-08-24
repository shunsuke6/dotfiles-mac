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

run_update update-vscode-firefox-debug.sh
run_update update-vscode-php-debug.sh
run_update update-java-debug.sh
run_update update-vscode-java-test.sh
run_update update-kotlin-debug-adapter.sh

if ((${#failures[@]} > 0)); then
  printf 'The following updates failed: %s\n' "${failures[*]}" >&2
  exit 1
fi
