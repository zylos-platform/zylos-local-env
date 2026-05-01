# ADR 0002: Kafka KRaft Mode (No ZooKeeper)

- **Status:** Accepted
- **Date:** 2026-05-01

## Context

Confluent Platform 8.0 (released 2024) **removed ZooKeeper**. KRaft is
mandatory. 

## Decision

Run a single-broker Kafka in **KRaft combined mode** locally. The broker
acts as both broker and controller.

## Rationale

- Aligns with production: AWS MSK fully supports KRaft, and we'll run KRaft
  there too.
- Fewer containers (one Kafka instead of Kafka + ZooKeeper).
- Faster startup, simpler operations.

## Trade-offs

- **Combined mode is for local dev only.** Production uses isolated
  controllers (`KAFKA_PROCESS_ROLES=controller`) for resilience.
- A single static `CLUSTER_ID` is required and must not change once a volume
  has been initialized.

## References

- Confluent Platform 8.0 release notes
- https://docs.confluent.io/platform/current/installation/docker/config-reference.html
