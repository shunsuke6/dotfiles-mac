#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update 'mise tools'

require_command mise

mise self-update -y
mise install
mise upgrade

ensure_directory "${HOME}/.zfunc"

if command -v uv >/dev/null 2>&1; then
  uv_completion=$(uv generate-shell-completion zsh)
  printf '%s\n' "${uv_completion}" >"${HOME}/.zfunc/_uv"
fi

poetry_completion=$(mise exec -- poetry completions zsh)
printf '%s\n' "${poetry_completion}" >"${HOME}/.zfunc/_poetry"

log_success 'mise tools updated.'
