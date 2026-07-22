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

declare -A MOUNT_MAP=(
    ["WORKSPACE_PATH"]="/workspace"
    ["CLAUDE_HOME"]="/home/vscode/.claude"
    ["NPM_CACHE"]="/home/vscode/.npm"
    ["PIP_CACHE"]="/home/vscode/.cache/pip"
    ["GO_MOD_CACHE"]="/go/pkg"
    ["GO_CACHE"]="/home/vscode/.cache/go-build"
)

# Create each mount target and fix ownership (Req 9: set permissions)
for env_var in "${!MOUNT_MAP[@]}"; do
    container_path="${MOUNT_MAP[$env_var]}"
    sudo mkdir -p "$container_path" 2>/dev/null || mkdir -p "$container_path"
    sudo chown -R vscode:vscode "$container_path" 2>/dev/null || true
done


for env_var in "${!MOUNT_MAP[@]}"; do
    container_path="${MOUNT_MAP[$env_var]}"
    mountpoint -q "$container_path" 2>/dev/null \
        || echo "WARNING: $container_path is not a mounted volume (${env_var} may be misconfigured in .env)"
done

DOCKER_SOCK="${DOCKER_SOCKET:-/var/run/docker.sock}"
if [[ -S "$DOCKER_SOCK" ]]; then
    echo "Docker socket found at ${DOCKER_SOCK}."
else
    echo "WARNING: Docker socket not found at ${DOCKER_SOCK}."
fi

for tool in node python3 go docker; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "  ${tool}: $(command -v "$tool")"
    else
        echo "WARNING: ${tool} not found in PATH."
    fi
done

echo "Environment prepared."
