# Build, deployment and task updates

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `PATCH /builds/{guid}`
- `PATCH /deployments/{guid}`
- `POST /deployments/{guid}/actions/continue`
- `POST /tasks/{guid}/actions/cancel`
- `PATCH /tasks/{guid}`

Extend `Builds`, `DeploymentsV3` and `Tasks`.
`Tasks.cancel` currently sends the legacy `PUT /tasks/{guid}/cancel`. Switch it to the POST below and update its test.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
