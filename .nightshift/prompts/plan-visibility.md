# Service plan visibility

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /service_plans/{guid}/visibility`
- `PATCH /service_plans/{guid}/visibility`
- `DELETE /service_plans/{guid}/visibility/{org_guid}`

Extend `ServicePlansV3`. `updateVisibility` already exists and sends POST (apply). Do not change it.
Add get, replace (PATCH) and remove-organization.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
