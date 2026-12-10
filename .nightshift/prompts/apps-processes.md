# App and process leftovers

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /processes/{guid}/process_instances`
- `PATCH /apps/{guid}/processes/{type}`
- `GET /apps/{guid}/manifest`
- `POST /apps/{guid}/actions/clear_buildpack_cache`

Extend `ApplicationsV3` and `Processes`. The app manifest response is YAML text.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
