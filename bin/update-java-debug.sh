#!/bin/bash

ESC=$(printf '\033')
printf "${ESC}[1;36m%s${ESC}[m\n" '***** java-debug updating... *****'

repo_root="${HOME}/dev/vscode"
repo_dir="${repo_root}/java-debug"
repo_url=https://github.com/microsoft/java-debug.git

if [[ ! -d ${repo_root} ]]; then
  mkdir -p "${repo_root}" ||
    (printf "${ESC}[1;31m%s${ESC}[m\n" '***** ~/dev/vscode could NOT be created. *****' &&
      exit 1)
fi

if [[ ! -e ${repo_dir} ]]; then
  git clone "${repo_url}" "${repo_dir}" ||
    (printf "${ESC}[1;31m%s${ESC}[m\n" '***** git repository could NOT be cloned. *****' &&
      exit 2)
fi

if [[ ! -d ${repo_dir}/.git ]] || [[ $(git -C "${repo_dir}" remote get-url origin) != "${repo_url}" ]]; then
  printf "${ESC}[1;31m%s${ESC}[m\n" '***** java-debug is NOT the expected git repository. *****'
  exit 3
fi

(cd "${repo_dir}" &&
  git pull --ff-only &&
  ./mvnw clean install &&
  printf "${ESC}[1;32m%s${ESC}[m\n" '***** java-debug updated. *****.' &&
  exit 0) ||
  (printf "${ESC}[1;31m%s${ESC}[m\n" '***** java-debug update failed. *****' &&
    exit 4)
