#!/bin/bash

ESC=$(printf '\033')
printf "${ESC}[1;36m%s${ESC}[m\n" '***** kotlin-debug-adapter updating... *****'

if ! command -v npm 1>/dev/null 2>&1; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** npm NOT installed. *****'
  exit 1
fi

repo_root="${HOME}/dev/vscode"
repo_dir="${repo_root}/kotlin-debug-adapter"
repo_url=https://github.com/fwcd/kotlin-debug-adapter.git

if [[ ! -d ${repo_root} ]]; then
  mkdir -p "${repo_root}" ||
    (printf "${ESC}[1;31m%s${ESC}[m\n" '***** ~/dev/vscode could NOT be created. *****' &&
      exit 2)
fi

if [[ ! -e ${repo_dir} ]]; then
  git clone "${repo_url}" "${repo_dir}" ||
    (printf "${ESC}[1;31m%s${ESC}[m\n" '***** git repository could NOT be cloned. *****' &&
      exit 3)
fi

if [[ ! -d ${repo_dir}/.git ]] || [[ $(git -C "${repo_dir}" remote get-url origin) != "${repo_url}" ]]; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** kotlin-debug-adapter is NOT the expected git repository. *****'
  exit 4
fi

(cd "${repo_dir}" &&
  git pull --ff-only &&
  ./gradlew :adapter:installDist &&
  printf "${ESC}[1;32m%s${ESC}[m\n" '***** kotlin-debug-adapter updated. *****.' &&
  exit 0) ||
  (printf "${ESC}[1;31m%s${ESC}[m\n" '***** kotlin-debug-adapter update failed. *****' &&
    exit 5)
