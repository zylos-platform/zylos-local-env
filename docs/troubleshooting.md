# Troubleshooting

## OpenSearch fails to start, logs say `max virtual memory areas vm.max_map_count [65530] is too low`

Run `make wsl-setup` once. This sets `vm.max_map_count=262144`. WSL2 needs
this manually; native Linux usually has it.

## Kafka logs show `cluster id mismatch`

Your `kafka-data` volume was initialized with a different `CLUSTER_ID`.
Either:
- Run `make reset` (loses Kafka data), or
- Edit `compose.yaml` to match the existing `CLUSTER_ID` (recover by
  reading the `meta.properties` file inside the volume).

## Keycloak takes forever to start

Normal on first boot — it imports the realm and runs migrations. Subsequent
starts are < 30s. The healthcheck has a 60s `start_period`.

## Containers can reach each other but my Spring Boot app on the host can't reach Kafka

Connect from the host using `localhost:9092` (the `PLAINTEXT_HOST` listener).
Containers on the `zylos-local` network use `kafka:29092`. Don't mix them.

## Port already in use

Another process owns the port. Either:
- Kill that process (`sudo lsof -i :5432` to find it), or
- Override the port in `.env` (e.g., `POSTGRES_PORT=15432`).

## Docker Desktop says "WSL integration is disabled"

Open Docker Desktop → Settings → Resources → WSL Integration → enable for
your Ubuntu distro → Apply.

## I want to wipe absolutely everything and start over

```bash
make down-volumes
docker system prune -af --volumes
make up
```
