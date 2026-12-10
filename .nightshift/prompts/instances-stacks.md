# Service instance details and apps of a stack

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /service_instances/{guid}/relationships/shared_spaces/usage_summary`
- `GET /service_instances/{guid}/permissions`
- `GET /stacks/{guid}/apps`

Extend `ServiceInstancesV3` and `StacksV3`.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
