FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        git curl wget jq unzip zip vim nano ca-certificates \
        build-essential bash-completion tree htop \
        iputils-ping dnsutils net-tools procps less && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /var/cache/apt/*

FROM builder AS runtime

ENV DEBIAN_FRONTEND=noninteractive

# Copy devcontainer scripts and config into final image
COPY .devcontainer/scripts/ /opt/devcontainer-scripts/
COPY .devcontainer/config/ /opt/devcontainer-config/
ENV DEVCONTAINER_CONFIG_DIR=/opt/devcontainer-config

# Create directories with proper ownership for volume mounts
RUN mkdir -p /workspace /home/vscode/.claude /home/vscode/.npm \
    /home/vscode/.cache/pip /home/vscode/.cache/go-build /go/pkg && \
    chown -R vscode:vscode /workspace /home/vscode/.claude /home/vscode/.npm \
    /home/vscode/.cache /go/pkg

WORKDIR /workspace
