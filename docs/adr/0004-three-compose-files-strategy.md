# ADR 0004: Three Compose Files (core, tools, observability)

- **Status:** Accepted
- **Date:** 2026-05-01

## Context

A typical local-dev compose stack grows to 15+ services. Loading all of them
on every developer's laptop is wasteful, most days you only need Postgres
and Kafka.

## Decision

Split the stack into three compose files combined via overrides:

- `compose.yaml` — core stateful infrastructure (always needed).
- `compose.tools.yaml` — admin UIs (sometimes needed).
- `compose.observability.yaml` — metrics/logs/traces (occasionally needed).

Run combinations via `docker compose -f ... -f ... up`, exposed through
Makefile shortcuts.

## Rationale

- Memory efficiency: developers can run only what they need.
- Cognitive load: smaller files, easier to read.
- Cleaner mental model: "what do I need today?" maps to "which target?"

## Alternative Rejected

A single compose file with profiles (`profiles: [tools, observability]`).
Profiles work but require `--profile` flags everywhere; multiple files +
Makefile is more discoverable.
