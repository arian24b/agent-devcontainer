#!/usr/bin/env bash

set -Eeuo pipefail

TARGETS=(
    /workspace
    /cache
    /home/vscode/.claude
)

for target in "${TARGETS[@]}"; do
    [[ -e "$target" ]] || continue
    OWNER="$(stat -c %u "$target")"
    if [[ "$OWNER" != "$(id -u)" ]]; then
        sudo chown -R "$(id -u):$(id -g)" "$target"
    fi
done
echo "Permissions OK."
