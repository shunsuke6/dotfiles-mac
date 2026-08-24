#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update kotlin-debug-adapter

require_command git
require_command java
require_command npm

repo_dir="${HOME}/dev/vscode/kotlin-debug-adapter"
repo_url=https://github.com/fwcd/kotlin-debug-adapter.git

prepare_git_repository "${repo_url}" "${repo_dir}"
cd "${repo_dir}"
./gradlew :adapter:installDist

log_success 'kotlin-debug-adapter updated.'
