# Zylos Local Environment — convenience targets.

.PHONY: help up up-tools up-obs up-all down down-volumes reset status logs ps wsl-setup

# Default compose files for each profile
COMPOSE_CORE := -f compose.yaml
COMPOSE_TOOLS := -f compose.yaml -f compose.tools.yaml
COMPOSE_OBS := -f compose.yaml -f compose.observability.yaml
COMPOSE_ALL := -f compose.yaml -f compose.tools.yaml -f compose.observability.yaml

help:  ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-15s %s\n", $$1, $$2}'

up:  ## Start core infrastructure (Postgres, Mongo, Redis, Kafka, Keycloak, OpenSearch)
	@if [ ! -f .env ]; then cp .env.example .env; echo "Created .env from .env.example"; fi
	docker compose $(COMPOSE_CORE) up -d
	@./scripts/status.sh

up-tools:  ## Start core + admin UIs (Kafka UI, pgAdmin, Mongo Express, etc.)
	@if [ ! -f .env ]; then cp .env.example .env; fi
	docker compose $(COMPOSE_TOOLS) up -d
	@./scripts/status.sh

up-obs:  ## Start core + observability (Prom, Grafana, Tempo, Loki, OTel)
	@if [ ! -f .env ]; then cp .env.example .env; fi
	docker compose $(COMPOSE_OBS) up -d
	@./scripts/status.sh

up-all:  ## Start everything
	@if [ ! -f .env ]; then cp .env.example .env; fi
	docker compose $(COMPOSE_ALL) up -d
	@./scripts/status.sh

down:  ## Stop all services (keeps data volumes)
	docker compose $(COMPOSE_ALL) down

down-volumes:  ## Stop all services AND delete data (DESTRUCTIVE)
	docker compose $(COMPOSE_ALL) down -v

reset: down-volumes up  ## Full reset (deletes data, restarts core)

ps:  ## Show running services
	docker compose $(COMPOSE_ALL) ps

status:  ## Show health of every service
	@./scripts/status.sh

logs:  ## Tail logs of a specific service: make logs SERVICE=postgres
	@docker compose $(COMPOSE_ALL) logs -f $(SERVICE)

wsl-setup:  ## One-time WSL kernel parameter setup (for OpenSearch)
	@./scripts/wsl-setup.sh
