# Review tonight's work

Review the v3 client code for these endpoints, added tonight:

- `GET /app_usage_events/{guid}`
- `GET /app_usage_events`
- `POST /app_usage_events/actions/destructively_purge_all_and_reseed`
- `GET /service_usage_events/{guid}`
- `GET /service_usage_events`
- `POST /service_usage_events/actions/destructively_purge_all_and_reseed`
- `GET /environment_variable_groups/{name}`
- `PATCH /environment_variable_groups/{name}`
- `GET /info`
- `GET /info/usage_summary`
- `GET /service_plans/{guid}/visibility`
- `PATCH /service_plans/{guid}/visibility`
- `DELETE /service_plans/{guid}/visibility/{org_guid}`
- `GET /spaces/{guid}/features`
- `POST /spaces/{guid}/manifest_diff`
- `GET /spaces/{guid}/usage_summary`
- `GET /spaces/{guid}/users`
- `GET /organizations/{guid}/users`

Compare each request and response type with the API reference in `/opt/capi` (presenters and messages first).
Look for: wrong paths or verbs, misspelled or missing JSON fields, wrong nullability, filters that are not
sent, missing accessors, removed or renamed public API.

Write `REVIEW.md` with findings ordered by severity, each with file, line and the evidence.
Do not change any source file. Do not invent findings.
