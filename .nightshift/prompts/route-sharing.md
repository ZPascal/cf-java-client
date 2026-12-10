# Route sharing, transfer and destination update

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `POST /routes/{guid}/relationships/shared_spaces`
- `DELETE /routes/{guid}/relationships/shared_spaces/{space_guid}`
- `GET /routes/{guid}/relationships/shared_spaces`
- `PATCH /routes/{guid}/relationships/space`
- `PATCH /routes/{guid}/destinations/{destination_guid}`

Extend `RoutesV3`.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
