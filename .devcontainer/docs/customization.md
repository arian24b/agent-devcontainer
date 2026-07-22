# Customization Guide

## Changing Volume Paths

Edit `.devcontainer/.env` to change where data is stored on the host:

```env
WORKSPACE_PATH=../workspace
CLAUDE_HOME=../data/claude
NPM_CACHE=../data/npm
PIP_CACHE=../data/pip
GO_CACHE=../data/go/build
GO_MOD_CACHE=../data/go/pkg
```

## Changing User UID/GID

```env
UID=1000
GID=1000
```

## Proxy Settings

```env
HTTP_PROXY=http://proxy:8080
HTTPS_PROXY=http://proxy:8080
NO_PROXY=localhost,127.0.0.1
```

## Timezone

```env
TZ=Asia/Tehran
```

## Adding a New Service

1. Create a compose file in `.devcontainer/docker/services/` (e.g., `mongodb.yml`)
2. Reference it in `.devcontainer/docker/compose.override.yml` or run directly:
   ```bash
   docker compose -f docker-compose.yml -f .devcontainer/docker/services/mongodb.yml up mongodb
   ```
3. Add an `ENABLE_MONGODB` flag to `.env` if you want conditional startup

## Claude Configuration

Claude settings are stored in `.devcontainer/config/claude/`:
- `settings.json` — Claude Code settings
- `mcp.json` — MCP server configurations
- `config.json` — Additional Claude config

These are copied to `/home/vscode/.claude/` inside the container via `bootstrap-config.sh`.
