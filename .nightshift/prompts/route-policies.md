# Route policies

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /route_policies`
- `GET /route_policies/{guid}`
- `POST /route_policies`
- `PATCH /route_policies/{guid}`
- `DELETE /route_policies/{guid}`

New area `routepolicies`, accessor `routePoliciesV3()`. This API is new: say in the Javadoc that older Cloud Controllers do not have it.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
