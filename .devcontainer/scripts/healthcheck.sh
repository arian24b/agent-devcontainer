#!/usr/bin/env bash

set -Eeuo pipefail

FAILED=0

check_command() {
    local CMD="$1"
    printf "%-25s" "$CMD"
    if command -v "$CMD" >/dev/null 2>&1
    then
        echo "OK"
    else
        echo "FAILED"
        FAILED=1
    fi
}

echo
echo "Running Health Check"
echo

check_command python3
check_command pip3
check_command node
check_command npm
check_command go
check_command git
check_command docker
check_command claude

echo

echo "Checking Docker daemon..."

if docker info >/dev/null 2>&1
then
    echo "Docker daemon reachable"
else
    echo "Docker daemon unreachable"
    FAILED=1
fi

echo
echo "Checking Docker Compose..."
docker compose version >/dev/null 2>&1 || FAILED=1
echo
echo "Checking Claude configuration..."
mkdir -p "${HOME}/.claude"
echo

if [[ ${FAILED} -eq 1 ]]
then
    echo "Health Check Failed"
    exit 1
fi

echo "Health Check Passed"
