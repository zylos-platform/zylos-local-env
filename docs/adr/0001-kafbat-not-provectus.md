# ADR 0001: Kafbat UI over Provectus kafka-ui

- **Status:** Accepted
- **Date:** 2026-05-01

## Context

`provectuslabs/kafka-ui` is the default Kafka UI. As of
September 2023, Provectus paused active development on the project. A known
RCE vulnerability (CVE-2023-52251) took six months to patch. The original
maintainers forked it to `kafbat/kafka-ui`, where active development now
happens.

## Decision

Use `ghcr.io/kafbat/kafka-ui:latest` (Kafbat fork). Never use
`provectuslabs/kafka-ui`.

## Rationale

- Active maintenance and timely security patches.
- Same UI, same configuration shape drop-in replacement.
- Image is published on GitHub Container Registry; no Docker Hub rate-limit
  issues.

## References

- https://github.com/kafbat/kafka-ui
- https://factorhouse.io/articles/top-kafka-ui-tools-in-2026-a-practical-comparison-for-engineering-teams
