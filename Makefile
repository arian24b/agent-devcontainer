.DEFAULT_GOAL := help

DC := docker compose \
	-f .devcontainer/docker-compose.yml \
	-f .devcontainer/docker/compose.override.yml

PROFILES ?=

help:
	@echo ""
	@echo "Available targets"
	@echo ""
	@echo "  make build"
	@echo "  make up"
	@echo "  make down"
	@echo "  make restart"
	@echo "  make logs"
	@echo "  make shell"
	@echo "  make doctor"
	@echo "  make clean"
	@echo ""
	@echo "Services"
	@echo ""
	@echo "  make postgres"
	@echo "  make redis"
	@echo "  make ollama"
	@echo "  make minio"
	@echo ""

build:
	$(DC) build

up:
	$(DC) up -d

down:
	$(DC) down

restart: down up

logs:
	$(DC) logs -f

ps:
	$(DC) ps

shell:
	docker exec -it $$(docker ps -qf "label=devcontainer.local_folder") bash

doctor:
	@echo "Docker"
	@docker version
	@echo
	@echo "Compose"
	@docker compose version

clean:
	$(DC) down -v --remove-orphans

postgres:
	$(DC) --profile postgres up -d

redis:
	$(DC) --profile redis up -d

ollama:
	$(DC) --profile ollama up -d

minio:
	$(DC) --profile minio up -d
