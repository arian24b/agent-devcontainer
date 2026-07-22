FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        git \
        curl \
        wget \
        jq \
        unzip \
        zip \
        vim \
        nano \
        ca-certificates \
        build-essential \
        bash-completion \
        tree \
        htop \
        iputils-ping \
        dnsutils \
        net-tools \
        procps \
        less && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY .devcontainer/scripts/ /opt/devcontainer-scripts/
COPY .devcontainer/config/ /opt/devcontainer-config/
ENV DEVCONTAINER_CONFIG_DIR=/opt/devcontainer-config

WORKDIR /workspace
