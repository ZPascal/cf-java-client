# Droplet and package updates and bits

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `PATCH /droplets/{guid}`
- `POST /droplets/{guid}/upload`
- `GET /droplets/{guid}/download`
- `PATCH /packages/{guid}`

Extend `Droplets` and `Packages`. Follow `Packages.upload` and `Packages.download` for multipart and binary bodies.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
