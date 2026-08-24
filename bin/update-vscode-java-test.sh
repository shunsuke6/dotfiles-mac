#!/bin/bash

ESC=$(printf '\033')
printf "${ESC}[1;36m%s${ESC}[m\n" '***** vscode-java-test updating... *****'

if ! command -v npm 1>/dev/null 2>&1; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** npm NOT installed. *****'
  exit 1
fi

repo_root="${HOME}/dev/vscode"
repo_dir="${repo_root}/vscode-java-test"
repo_url=https://github.com/microsoft/vscode-java-test.git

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
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** vscode-java-test is NOT the expected git repository. *****'
  exit 4
fi

(cd "${repo_dir}" &&
  git pull --ff-only &&
  if [[ -f package-lock.json || -f npm-shrinkwrap.json ]]; then
    npm ci
  else
    npm install
  fi &&
  npm run build-plugin &&
  printf "${ESC}[1;32m%s${ESC}[m\n" '***** vscode-java-test updated. *****.' &&
  exit 0) ||
  (printf "${ESC}[1;31m%s${ESC}[m\n" '***** vscode-java-test update failed. *****' &&
    exit 5)
