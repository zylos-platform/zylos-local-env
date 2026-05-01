# ADR 0003: Use `compose.yaml` (Modern Naming)

- **Status:** Accepted
- **Date:** 2026-05-01

## Context

Docker Compose has supported the file name `compose.yaml` (or `compose.yml`)
since v2 (2021). The legacy `docker-compose.yml` is still recognized but
discouraged. The legacy `version:` key inside the file is also obsolete.

## Decision

- Use `compose.yaml` (no `docker-` prefix, with `.yaml` extension).
- Do not include a `version:` key the format is implicitly v3.x in modern
  Compose.

## Rationale

- Consistent with current Docker documentation.
- Signals modernity in the codebase.
- Compose v2 is the only supported version going forward.

## References

- https://docs.docker.com/compose/compose-application-model/
