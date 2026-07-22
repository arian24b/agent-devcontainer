#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SCRIPTS=(
    before-start.sh
    permissions.sh
    install-claude.sh
    bootstrap-config.sh
    after-start.sh
    healthcheck.sh
)

for script in "${SCRIPTS[@]}"
do
    echo
    echo "Running ${script}"
    bash "${SCRIPT_DIR}/${script}"
done

echo
echo "Initialization completed."
