#!/usr/bin/env bash
set -euo pipefail

[[ ${CI_COMMIT_TAG:-} =~ ^v26\.[0-9]+\.[0-9]+$ ]]
dir="node-${CI_COMMIT_TAG}-linux-amd64"
actual=$("$dir/bin/node" --version)
[[ $actual == "$CI_COMMIT_TAG" ]]
tar -czf "$dir.tar.gz" "$dir"
