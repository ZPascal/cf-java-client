# Revisions

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /apps/{guid}/revisions`
- `GET /apps/{guid}/revisions/deployed`
- `GET /revisions/{guid}`
- `GET /revisions/{guid}/environment_variables`
- `PATCH /revisions/{guid}`

New area `revisions`, accessor `revisionsV3()`. Put all five methods there.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
