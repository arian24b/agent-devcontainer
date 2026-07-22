#!/usr/bin/env bash

set -Eeuo pipefail

echo
echo "======================================"
echo "     AI Agent DevContainer Ready"
echo "======================================"
echo

show_version() {
    local name="$1"
    shift
    printf "%-20s" "$name"
    if "$@" >/dev/null 2>&1; then
        "$@" | head -n1
    else
        echo "Not Installed"
    fi
}

show_version "Python" python3 --version
show_version "Pip" pip3 --version
show_version "Node" node --version
show_version "npm" npm --version
show_version "Go" go version
show_version "Docker" docker --version
show_version "Compose" docker compose version
show_version "Git" git --version

echo

if command -v claude >/dev/null 2>&1; then
    claude --version
else
    echo "Claude Code not installed"
fi

echo
echo "Workspace"
pwd
echo
echo "Ready."
