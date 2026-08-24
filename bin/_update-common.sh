#!/usr/bin/env bash

ESC=$(printf '\033')

log_info() {
  printf "${ESC}[1;36m***** %s *****${ESC}[m\n" "$1"
}

log_success() {
  printf "${ESC}[1;32m***** %s *****${ESC}[m\n" "$1"
}

log_error() {
  printf "${ESC}[1;31m***** %s *****${ESC}[m\n" "$1" >&2
}

handle_update_error() {
  local exit_code=$1
  local line_number=$2
  local command=$3

  log_error "${UPDATE_NAME} failed at line ${line_number}: ${command} (exit ${exit_code})."
  exit "${exit_code}"
}

init_update() {
  UPDATE_NAME=$1
  trap 'handle_update_error "$?" "${LINENO}" "${BASH_COMMAND}"' ERR
  log_info "${UPDATE_NAME} updating..."
}

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    log_error "$1 NOT installed."
    exit 127
  fi
}

ensure_directory() {
  mkdir -p "$1"
}

prepare_git_repository() {
  local repo_url=$1
  local repo_dir=$2
  local origin_url

  ensure_directory "${repo_dir%/*}"
  if [[ ! -e ${repo_dir} ]]; then
    git clone "${repo_url}" "${repo_dir}"
  fi

  origin_url=$(git -C "${repo_dir}" remote get-url origin 2>/dev/null || true)
  if [[ ! -d ${repo_dir}/.git || ${origin_url} != "${repo_url}" ]]; then
    log_error "${UPDATE_NAME} is NOT the expected git repository."
    exit 1
  fi

  git -C "${repo_dir}" pull --ff-only
}

install_node_dependencies() {
  if [[ -f package-lock.json || -f npm-shrinkwrap.json ]]; then
    npm ci
  else
    npm install
  fi
}

run_updates() {
  local script_dir=$1
  local script_name
  local failures=()
  shift

  for script_name in "$@"; do
    if ! "${script_dir}/${script_name}"; then
      failures+=("${script_name}")
    fi
  done

  if ((${#failures[@]} > 0)); then
    log_error "The following updates failed: ${failures[*]}"
    exit 1
  fi
}
