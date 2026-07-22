# Architecture

## Overview

This DevContainer provides an isolated development environment for running AI agents safely.

## Components

### Container
- **Base Image**: `mcr.microsoft.com/devcontainers/base:ubuntu-24.04`
- **User**: `vscode` (non-root, UID/GID configurable via `.env`)
- **Languages**: Node.js LTS, Python 3, Go (via DevContainer Features)
- **Tools**: Docker CLI (DooD), GitHub CLI, Claude Code CLI

### Volume Mounts
| Host Path (`.env` var) | Container Path | Purpose |
|---|---|---|
| `${WORKSPACE_PATH}` | `/workspace` | Project workspace |
| `${CLAUDE_HOME}` | `/home/vscode/.claude` | Claude config/data |
| `${NPM_CACHE}` | `/home/vscode/.npm` | npm cache |
| `${PIP_CACHE}` | `/home/vscode/.cache/pip` | pip cache |
| `${GO_MOD_CACHE}` | `/go/pkg` | Go modules |
| `${GO_CACHE}` | `/home/vscode/.cache/go-build` | Go build cache |

### Networking
- Bridge network `ai-dev` for container communication
- Docker socket shared for DooD (Docker outside of Docker)

### Security
- Non-root user (`vscode`)
- `cap_drop: ALL` with minimal `cap_add` (CHOWN, SETUID, SETGID)
- `no-new-privileges` enabled
- `init: true` (tini as PID 1)

### Lifecycle Scripts
1. `before-start.sh` — Create directories, verify volumes, check Docker socket, verify tools
2. `permissions.sh` — Fix ownership of mounted volumes
3. `install-claude.sh` — Install Claude Code CLI via npm
4. `bootstrap-config.sh` — Bootstrap Claude configuration from templates
5. `after-start.sh` — Display environment summary
6. `healthcheck.sh` — Verify all tools are accessible
