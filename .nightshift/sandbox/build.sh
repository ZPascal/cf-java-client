#!/usr/bin/env bash
# Build the cfjc-nightshift image. Needs network. Rebuild when pom.xml dependencies change.
# Usage: .nightshift/sandbox/build.sh   (RUNTIME=podman|docker to choose)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="$(git -C "$here" rev-parse --show-toplevel)"
runtime="${RUNTIME:-$(command -v podman >/dev/null && echo podman || echo docker)}"
context="$(mktemp -d)"
trap 'rm -rf "$context"' EXIT

cp "$here"/{Dockerfile,mvn-offline,check-all,check-endpoints} "$context/"
mkdir "$context/project"
git -C "$repo" archive HEAD | tar -x -C "$context/project"
# git archive leaves submodules out, and the protobuf build needs them.
[ -n "$(ls -A "$repo"/vendor/*/ 2>/dev/null)" ] || { echo "run: git submodule update --init" >&2; exit 1; }
cp -r "$repo/vendor/." "$context/project/vendor/"

# Offline API reference for the agents: docs, request messages and presenters of CAPI v3.
git clone -q --depth 1 --filter=blob:none --sparse \
    https://github.com/cloudfoundry/cloud_controller_ng.git "$context/ccng"
git -C "$context/ccng" sparse-checkout set config docs/v3 app/messages app/presenters/v3 app/controllers/v3
mkdir -p "$context/capi"
cp -r "$context/ccng"/{config,docs,app} "$context/capi/"
rm -rf "$context/ccng"

"$runtime" build -t cfjc-nightshift:latest "$context"
