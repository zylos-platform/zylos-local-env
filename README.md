# zylos-local-env

The Docker Compose stack that powers Zylos local development. Bring up
Postgres, MongoDB, Redis, Kafka (KRaft), Keycloak, OpenSearch, and
optional admin UIs / observability with one command.

## Quick Start (Inside WSL)

```bash
# One-time setup for WSL2 (OpenSearch needs higher vm.max_map_count)
make wsl-setup

# Bring up the core stack
make up

# Verify everything is healthy
make status
```

Then connect your services:

| Service | Connection |
|---------|-----------|
| Postgres | `localhost:5432` (databases pre-created per service) |
| Mongo | `localhost:27017` |
| Redis | `localhost:6379` (password: `zylos_dev_pw`) |
| Kafka | `localhost:9092` |
| Schema Registry | `http://localhost:8081` |
| OpenSearch | `http://localhost:9200` |
| Keycloak | `http://localhost:8180` (realm: `zylos`) |

## Profiles

| Command          | Adds |
|------------------|------|
| `make up`        | Core only |
| `make up-tools`  | + Kafbat Kafka UI, pgAdmin, Mongo Express, Redis Commander, MailHog, OpenSearch Dashboards |
| `make up-obs`    | + Prometheus, Grafana, Tempo, Loki, OTel Collector |
| `make up-all`    | Everything |

## Documentation

- [Developer Guide](docs/README.md)
- [Service Ports](docs/service-ports.md)
- [Default Credentials](docs/credentials.md)
- [Troubleshooting](docs/troubleshooting.md)

## Architecture Decisions

- [ADR 0001: Kafbat over Provectus](docs/adr/0001-kafbat-not-provectus.md)
- [ADR 0002: Kafka KRaft, no ZooKeeper](docs/adr/0002-kafka-kraft-no-zookeeper.md)
- [ADR 0003: `compose.yaml` modern naming](docs/adr/0003-compose-yaml-modern-naming.md)
- [ADR 0004: Three-compose-files strategy](docs/adr/0004-three-compose-files-strategy.md)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). All version bumps go through PR.
