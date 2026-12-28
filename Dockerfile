# PostgreSQL for the homelab apps (homelab-gitops charts/postgres): the official postgres:18-alpine
# image without gosu.
#
# gosu is a Go binary the entrypoint only runs when the container starts as root, to drop to the
# postgres user. charts/postgres starts the container as uid 70, so it never ran, but Trivy still
# reported every Go standard-library CVE in it (built with Go 1.24.6, ~26 HIGH and a CRITICAL in
# December 2026) and only the image maintainers can rebuild it. Without the file the findings go,
# and starting this image as root fails loudly ("gosu: not found") instead of running as root.
#
# Updates: Dependabot bumps the digest below (7 days after a new build). Each commit on main is
# built, smoke-tested, scanned and pushed as ghcr.io/alexiscarbillet/homelab-postgres:sha-<commit>
# by .github/workflows/image.yml; then set image.tag in homelab-gitops charts/postgres/values.yaml.
FROM postgres:19-alpine@sha256:6b82e2d3451fb17269ec8993e3aaad8e02f8d729c8c207a0a3cb83a3e938b6b8

# apk upgrade: Alpine patch releases (same ABI) between two upstream builds.
RUN apk upgrade --no-cache \
 && rm /usr/local/bin/gosu \
 && ! command -v gosu

LABEL org.opencontainers.image.source="https://github.com/alexiscarbillet/homelab-postgres" \
      org.opencontainers.image.description="postgres:18-alpine without gosu, for the homelab apps"
