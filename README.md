# AI Agent DevContainer

Self-contained development sandbox for AI agents. Pre-loaded with Node.js LTS, Python 3, Go, and Claude Code CLI. Docker socket shared for container-in-container workflows.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) 24+
- [Docker Compose](https://docs.docker.com/compose/install/) v2+
- [VS Code](https://code.visualstudio.com/) + [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)

## Quick Start

```bash
cp .devcontainer/.env.example .devcontainer/.env
```

Then in VS Code: **Command Palette** → `Dev Containers: Reopen in Container`

Everything installs automatically on first boot.

## Project Structure

```
.
├── .devcontainer/
│   ├── .env                    # Active config (gitignored — create from .env.example)
│   ├── .env.example            # Template — copy to .env and edit
│   ├── Dockerfile              # Base image: Ubuntu 24.04 + apt packages + COPY scripts/config
│   ├── devcontainer.json       # VS Code DevContainer config (features, extensions, lifecycle)
│   ├── docker-compose.yml      # Main compose: devcontainer service + volumes + healthcheck
│   ├── docker/
│   │   ├── compose.override.yml  # Profile overrides for side services
│   │   └── services/             # Per-service compose fragments
│   │       ├── postgres.yml
│   │       ├── redis.yml
│   │       ├── minio.yml
│   │       └── ollama.yml
│   ├── config/claude/          # Claude CLI config templates (copied to ~/.claude on first boot)
│   │   ├── config.json
│   │   ├── settings.json
│   │   └── mcp.json
│   └── scripts/                # Lifecycle scripts (baked into image at /opt/devcontainer-scripts/)
│       ├── init.sh             # postCreateCommand — runs all setup scripts
│       ├── before-start.sh     # Creates data directories
│       ├── permissions.sh      # Fixes file ownership
│       ├── install-claude.sh   # Installs Claude Code CLI via npm
│       ├── bootstrap-config.sh # Copies Claude config templates to ~/.claude
│       ├── after-start.sh      # Prints tool versions
│       └── healthcheck.sh      # postStartCommand — verifies all tools present
├── workspace/                  # Your project files (mounted at /workspace)
├── data/                       # Persistent caches (claude, npm, pip, go)
├── Makefile                    # CLI shortcuts
└── README.md
```

## Configuration

All settings live in `.devcontainer/.env`. Edit values then rebuild:

```bash
# Change Claude Code version
CLAUDE_VERSION=0.2.30

# Enable side services
ENABLE_POSTGRES=true
ENABLE_REDIS=true

# Override volume paths
WORKSPACE_PATH=../my-project
CLAUDE_HOME=../my-claude-data
```

After changing `.env`, rebuild the container: **Command Palette** → `Dev Containers: Rebuild Container`

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `UID` | `1000` | Container user UID |
| `GID` | `1000` | Container user GID |
| `USERNAME` | `vscode` | Container user name |
| `WORKSPACE_PATH` | `../workspace` | Host path mounted at `/workspace` |
| `DATA_PATH` | `../data` | Base data directory |
| `CLAUDE_HOME` | `../data/claude` | Claude config persistence path |
| `NPM_CACHE` | `../data/npm` | npm cache persistence |
| `PIP_CACHE` | `../data/pip` | pip cache persistence |
| `GO_CACHE` | `../data/go/build` | Go build cache persistence |
| `GO_MOD_CACHE` | `../data/go/pkg` | Go module cache persistence |
| `DOCKER_SOCKET` | `/var/run/docker.sock` | Docker socket path |
| `TZ` | `UTC` | Timezone |
| `HTTP_PROXY` | _(empty)_ | HTTP proxy |
| `HTTPS_PROXY` | _(empty)_ | HTTPS proxy |
| `NO_PROXY` | _(empty)_ | Proxy bypass list |
| `CLAUDE_VERSION` | `latest` | Claude Code CLI version |
| `ENABLE_POSTGRES` | `true` | Start PostgreSQL on boot |
| `ENABLE_REDIS` | `true` | Start Redis on boot |
| `ENABLE_OLLAMA` | `false` | Start Ollama on boot |
| `ENABLE_MINIO` | `false` | Start MinIO on boot |

## Optional Services

Start side services individually or all together:

```bash
make postgres    # PostgreSQL 16
make redis       # Redis 7
make ollama      # Ollama (local LLM runtime)
make minio       # MinIO (S3-compatible storage)
```

Or enable them in `.env` by setting `ENABLE_*` flags to `true`.

### Adding a Custom Service

1. Create `.devcontainer/docker/services/myapp.yml`:
   ```yaml
   services:
     myapp:
       image: myapp:latest
       profiles: ["myapp"]
       networks: [ai-dev]
   ```

2. Include it in `.devcontainer/docker/compose.override.yml`
3. Add a Makefile target:
   ```makefile
   myapp:
   	$(DC) --profile myapp up -d
   ```

## Makefile Targets

| Command | Description |
|---------|-------------|
| `make build` | Build container image |
| `make up` | Start devcontainer |
| `make down` | Stop devcontainer |
| `make restart` | Restart devcontainer |
| `make logs` | Follow container logs |
| `make shell` | Open shell inside container |
| `make doctor` | Check Docker/Compose versions |
| `make clean` | Remove containers + volumes |
| `make postgres` | Start PostgreSQL |
| `make redis` | Start Redis |
| `make ollama` | Start Ollama |
| `make minio` | Start MinIO |

## Troubleshooting

**`postStartCommand` fails with exit 127**
Scripts are baked into the image at `/opt/devcontainer-scripts/`. Rebuild the image: `make build` or `Dev Containers: Rebuild Container`.

**Docker socket not found inside container**
Verify Docker daemon is running on host. Check `DOCKER_SOCKET` in `.env` matches your system. On macOS with Colima, set `DOCKER_SOCKET=/Users/$USER/.colima/default/docker.sock`.

**Claude Code CLI not installed**
Check `CLAUDE_VERSION` in `.env`. Run `bash /opt/devcontainer-scripts/install-claude.sh` manually inside the container.

**Permission denied on mounted volumes**
Ensure `UID`/`GID` in `.env` match your host user. Run `id -u` / `id -g` on host to check.

**Container won't start**
Run `make doctor` to verify Docker + Compose. Check `make logs` for errors.

## Limitations

- **Single platform**: Built for `linux/amd64`. No ARM/multi-arch support.
- **No GPU**: No NVIDIA/CUDA support configured.
- **No CI pipeline**: No GitHub Actions or linting CI.
- **Docker-outside-of-Docker**: Uses socket sharing, not DinD. Container sees host Docker daemon.
