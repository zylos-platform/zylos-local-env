#!/usr/bin/env bash
###############################################################################
# status.sh — show health of every Zylos local service.
###############################################################################

set -euo pipefail

cd "$(dirname "$0")/.."

# Get the list of running zylos containers
containers="$(docker ps --filter "name=zylos-" --format '{{.Names}}' | sort)"

if [[ -z "${containers}" ]]; then
  echo "No Zylos containers running. Try \`make up\`."
  exit 0
fi

printf "\n%-30s %-12s %s\n" "SERVICE" "STATUS" "ENDPOINT"
printf "%-30s %-12s %s\n" "-------" "------" "--------"

while IFS= read -r name; do
  # Health status (if a healthcheck is defined)
  health="$(docker inspect --format '{{if .State.Health}}{{.State.Health.Status}}{{else}}running{{end}}' "${name}")"

  # Pretty endpoint
  case "${name}" in
    zylos-postgres)             endpoint="postgres://localhost:5432" ;;
    zylos-mongo)                endpoint="mongodb://localhost:27017" ;;
    zylos-redis)                endpoint="redis://localhost:6379" ;;
    zylos-kafka)                endpoint="kafka://localhost:9092" ;;
    zylos-schema-registry)      endpoint="http://localhost:8081" ;;
    zylos-opensearch)           endpoint="http://localhost:9200" ;;
    zylos-opensearch-dashboards) endpoint="http://localhost:5601" ;;
    zylos-keycloak-db)          endpoint="(internal)" ;;
    zylos-keycloak)             endpoint="http://localhost:8180" ;;
    zylos-kafka-ui)             endpoint="http://localhost:8090" ;;
    zylos-pgadmin)              endpoint="http://localhost:5050" ;;
    zylos-mongo-express)        endpoint="http://localhost:8082" ;;
    zylos-redis-commander)      endpoint="http://localhost:8083" ;;
    zylos-mailhog)              endpoint="http://localhost:8025" ;;
    zylos-grafana)              endpoint="http://localhost:3000" ;;
    zylos-prometheus)           endpoint="http://localhost:9090" ;;
    zylos-otel-collector)       endpoint="otlp://localhost:4317" ;;
    *)                          endpoint="-" ;;
  esac

  printf "%-30s %-12s %s\n" "${name}" "${health}" "${endpoint}"
done <<< "${containers}"

echo ""
