#!/usr/bin/env bash

set -Eeuo pipefail

VERSION="${CLAUDE_VERSION:-latest}"

if command -v claude >/dev/null 2>&1; then
    echo "Claude Code already installed."
    claude --version
    exit 0
fi

echo "Installing Claude Code..."
npm install --global "@anthropic-ai/claude-code@${VERSION}"
echo
claude --version
echo "Claude installed successfully."
