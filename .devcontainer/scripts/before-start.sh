#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"

ENV_FILE="${ROOT_DIR}/.devcontainer/.env"

if [[ -f "$ENV_FILE" ]]; then
    # shellcheck disable=SC1090
    source "$ENV_FILE"
fi

echo "Preparing development environment..."

DIRECTORIES=(
    "${WORKSPACE_PATH:-${ROOT_DIR}/workspace}"
    "${DATA_PATH:-${ROOT_DIR}/data}"
    "${CLAUDE_HOME:-${ROOT_DIR}/data/claude}"
    "${PIP_CACHE:-${ROOT_DIR}/data/pip}"
    "${NPM_CACHE:-${ROOT_DIR}/data/npm}"
    "${GO_CACHE:-${ROOT_DIR}/data/go/build}"
    "${GO_MOD_CACHE:-${ROOT_DIR}/data/go/pkg}"
)

for dir in "${DIRECTORIES[@]}"; do
    mkdir -p "$dir"
done

if [[ -S "${DOCKER_SOCKET:-/var/run/docker.sock}" ]]; then
    echo "Docker socket found."
else
    echo "WARNING: Docker socket not found."
fi

echo "Environment prepared."
