# Environment variable groups and info

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /environment_variable_groups/{name}`
- `PATCH /environment_variable_groups/{name}`
- `GET /info`
- `GET /info/usage_summary`

New areas `environmentvariablegroups` and `info`, accessors `environmentVariableGroupsV3()` and `infoV3()`.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
