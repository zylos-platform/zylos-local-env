# Zylos Local Environment — Developer Guide

The local environment that every Zylos service runs against during development.

## Quick Start

```bash
# One-time WSL kernel setup (only on Windows/WSL2)
make wsl-setup

# Start the core infrastructure
make up

# Or start everything (with admin UIs and observability)
make up-all

# Show status
make status

# Stop (keeps data)
make down

# Nuclear reset (deletes all data)
make reset
```

## What's Inside

See [`service-ports.md`](./service-ports.md) for a full list of services
with their ports and URLs.

## Profiles

| Command          | Includes |
|------------------|----------|
| `make up`        | Postgres, Mongo, Redis, Kafka, Schema Registry, OpenSearch, Keycloak |
| `make up-tools`  | Above + Kafbat UI, pgAdmin, Mongo Express, Redis Commander, MailHog, OpenSearch Dashboards |
| `make up-obs`    | Above + Prometheus, Grafana, Tempo, Loki, OTel Collector |
| `make up-all`    | Everything |

## Default Credentials

See [`credentials.md`](./credentials.md). All defaults are dev-only and
must NEVER appear in production.

## Troubleshooting

See [`troubleshooting.md`](./troubleshooting.md).

## Architecture Decisions

- [ADR 0001: Kafbat over Provectus](adr/0001-kafbat-not-provectus.md)
- [ADR 0002: Kafka KRaft, no ZooKeeper](adr/0002-kafka-kraft-no-zookeeper.md)
- [ADR 0003: `compose.yaml` (modern naming)](adr/0003-compose-yaml-modern-naming.md)
- [ADR 0004: Three-compose-files strategy](adr/0004-three-compose-files-strategy.md)
