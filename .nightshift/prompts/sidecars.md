# Sidecars

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `POST /apps/{guid}/sidecars`
- `GET /sidecars/{guid}`
- `GET /processes/{guid}/sidecars`
- `GET /apps/{guid}/sidecars`
- `PATCH /sidecars/{guid}`
- `DELETE /sidecars/{guid}`

New area `sidecars`, accessor `sidecarsV3()`.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
