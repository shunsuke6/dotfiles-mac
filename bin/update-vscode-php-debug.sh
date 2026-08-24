#!/usr/bin/env bash

set -Eeuo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=bin/_update-common.sh
source "${script_dir}/_update-common.sh"
init_update vscode-php-debug

require_command git
require_command npm

repo_dir="${HOME}/dev/vscode/vscode-php-debug"
repo_url=https://github.com/xdebug/vscode-php-debug.git

prepare_git_repository "${repo_url}" "${repo_dir}"
cd "${repo_dir}"
install_node_dependencies
npm run build

log_success 'vscode-php-debug updated.'
