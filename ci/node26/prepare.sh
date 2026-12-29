#!/usr/bin/env bash
set -euo pipefail

list=$(mktemp)
trap 'rm -f "$list"' EXIT
for component in main extended; do
    printf 'deb https://pr.ngrsoftlab.ru/repository/astra-cache-1.8.5-%s 1.8_x86-64 main\n' "$component"
done >"$list"
chmod 644 "$list"
options=(-o "Dir::Etc::sourcelist=$list" -o Dir::Etc::sourceparts=-)
apt-get "${options[@]}" update
apt-get "${options[@]}" install -y --no-install-recommends clang-19
clang++-19 --version
