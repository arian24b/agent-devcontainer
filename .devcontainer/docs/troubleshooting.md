# Troubleshooting

## Permission Denied on Volume Mounts

**Problem**: `mkdir: cannot create directory: Permission denied`

**Cause**: Docker auto-creates host directories as `root:root`. Container runs as `vscode` user.

**Fix**: `before-start.sh` runs `sudo chown -R vscode:vscode` on mount targets. If it still fails:
1. Check `cap_add` includes `CHOWN` in `docker-compose.yml`
2. Manually fix on host: `sudo chown -R 1000:1000 ../data/`
3. Rebuild: `make rebuild`

## Docker Socket Not Found

**Problem**: `WARNING: Docker socket not found`

**Fix**:
1. Ensure Docker daemon is running on host
2. Check `DOCKER_SOCKET` in `.env` points to correct socket path
3. On macOS with Docker Desktop: socket is at `/var/run/docker.sock`

## Claude CLI Not Found

**Problem**: `claude: command not found`

**Fix**:
1. Ensure `install-claude.sh` ran (check `init.sh` output)
2. Verify Node.js is installed (via devcontainer feature)
3. Try: `npm install -g @anthropic-ai/claude-code@latest`

## Container Won't Start

**Fix**:
1. Check `.env` file exists and has valid values
2. Verify all host paths in `.env` are accessible
3. Rebuild: `docker compose build --no-cache`
4. Check logs: `docker compose logs devcontainer`

## Health Check Failing

**Problem**: Health check reports unhealthy

**Fix**:
1. Check which tool is missing: `python3 --version && node --version && go version && docker version`
2. If tools missing, features may not have installed — rebuild container
3. Run `bash /opt/devcontainer-scripts/healthcheck.sh` manually for detailed output
