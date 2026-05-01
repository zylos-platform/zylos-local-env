# Zylos Local Environment — Port Map

## Core Infrastructure

| Service              | Host Port  | Container Port | Protocol |
|----------------------|------------|----------------|----------|
| PostgreSQL           | 5432       | 5432           | TCP      |
| MongoDB              | 27017      | 27017          | TCP      |
| Redis                | 6379       | 6379           | TCP      |
| Kafka (broker)       | 9092       | 9092           | TCP      |
| Kafka (internal)     | (n/a)      | 29092          | TCP      |
| Schema Registry      | 8081       | 8081           | HTTP     |
| OpenSearch           | 9200       | 9200           | HTTPS    |
| OpenSearch Dashboards| 5601       | 5601           | HTTP     |
| Keycloak             | 8180       | 8080           | HTTP     |

## Admin / Tooling UIs (compose.tools.yaml)

| Service              | Host Port  | URL                   |
|----------------------|------------|-----------------------|
| Kafbat Kafka UI      | 8090       | http://localhost:8090 |
| pgAdmin              | 5050       | http://localhost:5050 |
| Mongo Express        | 8082       | http://localhost:8082 |
| Redis Commander      | 8083       | http://localhost:8083 |
| MailHog SMTP         | 1025       | (SMTP)                |
| MailHog UI           | 8025       | http://localhost:8025 |

## Observability (compose.observability.yaml)

| Service              | Host Port  | URL                   |
|----------------------|------------|-----------------------|
| Grafana              | 3000       | http://localhost:3000 |
| Prometheus           | 9090       | http://localhost:9090 |
| Tempo (OTLP gRPC)    | 4317       | (OTLP gRPC)           |
| Tempo (OTLP HTTP)    | 4318       | (OTLP HTTP)           |
| Loki                 | 3100       | (HTTP API)            |

## Application Services

| Service          | Suggested Host Port |
|------------------|---------------------|
| Catalog          | 8101                |
| Cart             | 8102                |
| Inventory        | 8103                |
| Order            | 8104                |
| Payment          | 8105                |
| Checkout         | 8106                |
| Notification     | 8107                |
| Search           | 8108                |
| API Gateway      | 8000                |
| Vendor BFF       | 3002                |

> **Why 81xx?** Avoids Spring Boot's default 8080 (taken by Keycloak's container port) and the 8081 used by Schema Registry. Easy to remember, easy to extend.
