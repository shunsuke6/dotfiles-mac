#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update ghcup

require_command ghcup

ghcup upgrade
ghcup install ghc latest
ghcup install hls latest
ghcup install stack latest

log_success 'ghcup updated.'
