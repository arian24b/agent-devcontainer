#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"

CONFIG_DIR="${DEVCONTAINER_CONFIG_DIR:-${ROOT_DIR}/config}"
CLAUDE_CONFIG="${CONFIG_DIR}/claude"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"

mkdir -p "${CLAUDE_HOME}"

copy_if_missing() {

    local src="$1"
    local dst="$2"

    if [[ ! -f "$dst" ]]; then
        cp "$src" "$dst"
        echo "Created $(basename "$dst")"
    fi
}

copy_if_missing \
    "${CLAUDE_CONFIG}/config.json" \
    "${CLAUDE_HOME}/config.json"

copy_if_missing \
    "${CLAUDE_CONFIG}/settings.json" \
    "${CLAUDE_HOME}/settings.json"

copy_if_missing \
    "${CLAUDE_CONFIG}/mcp.json" \
    "${CLAUDE_HOME}/mcp.json"

echo "Claude configuration ready."
