# Default Credentials (Dev Only)

All credentials below are for the local development environment ONLY.
**Never use these in production.** Real credentials are managed by
Secrets Manager / External Secrets Operator on AWS.

## Database Services

| Service     | Username   | Password         | Connection URL                                                |
|-------------|------------|------------------|---------------------------------------------------------------|
| Postgres    | `zylos`    | `zylos_dev_pw`   | `jdbc:postgresql://localhost:5432/<service-database>`         |
| MongoDB     | `zylos`    | `zylos_dev_pw`   | `mongodb://zylos:zylos_dev_pw@localhost:27017/?authSource=admin` |
| Redis       | (none)     | `zylos_dev_pw`   | `redis://:zylos_dev_pw@localhost:6379`                        |

## Identity (Keycloak)

| Account       | Username | Password | Roles    |
|---------------|----------|----------|----------|
| Master admin  | `admin`  | `admin`  | (all)    |
| Test customer | `alice`  | `alice`  | customer |
| Test seller   | `bob`    | `bob`    | seller   |

## Admin UIs

| UI              | URL                   | Credentials                  |
|-----------------|-----------------------|------------------------------|
| Keycloak admin  | http://localhost:8180 | admin / admin                |
| Kafbat Kafka UI | http://localhost:8090 | (none)                       |
| pgAdmin         | http://localhost:5050 | admin@zylos.local / admin    |
| Mongo Express   | http://localhost:8082 | (none)                       |
| Redis Commander | http://localhost:8083 | (none)                       |
| MailHog UI      | http://localhost:8025 | (none)                       |
| Grafana         | http://localhost:3000 | (anonymous Admin)            |
| OpenSearch Dash | http://localhost:5601 | (security plugin disabled)   |
