#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update java-debug

require_command git
require_command java

repo_dir="${HOME}/dev/vscode/java-debug"
repo_url=https://github.com/microsoft/java-debug.git

prepare_git_repository "${repo_url}" "${repo_dir}"
cd "${repo_dir}"
./mvnw clean install

log_success 'java-debug updated.'
