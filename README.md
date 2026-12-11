# homelab-postgres

The official `postgres:18-alpine` image with `gosu` removed, for the homelab apps' databases
(homelab-gitops `charts/postgres`: the database and its nightly dump).

The chart starts the container as uid 70, so the entrypoint never needed gosu (it only uses it
to drop from root). Removing it removes the Go standard-library CVEs Trivy kept reporting in it.

- Image: `ghcr.io/alexiscarbillet/homelab-postgres:sha-<commit>`
- Built by [.github/workflows/image.yml](.github/workflows/image.yml): build, smoke test, Trivy
  scan, then push from main. An existing tag is never overwritten.
- Updates: Dependabot bumps the base digest in the [Dockerfile](Dockerfile); after merging, set
  `image.tag` in homelab-gitops `charts/postgres/values.yaml` to the new `sha-<commit>`.
