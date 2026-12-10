# Review tonight's work

Review the v3 client code for these endpoints, added tonight:

- `PATCH /droplets/{guid}`
- `POST /droplets/{guid}/upload`
- `GET /droplets/{guid}/download`
- `PATCH /packages/{guid}`
- `PATCH /builds/{guid}`
- `PATCH /deployments/{guid}`
- `POST /deployments/{guid}/actions/continue`
- `POST /tasks/{guid}/actions/cancel`
- `PATCH /tasks/{guid}`
- `GET /processes/{guid}/process_instances`
- `PATCH /apps/{guid}/processes/{type}`
- `GET /apps/{guid}/manifest`
- `POST /apps/{guid}/actions/clear_buildpack_cache`
- `GET /route_policies`
- `GET /route_policies/{guid}`
- `POST /route_policies`
- `PATCH /route_policies/{guid}`
- `DELETE /route_policies/{guid}`

Compare each request and response type with the API reference in `/opt/capi` (presenters and messages first).
Look for: wrong paths or verbs, misspelled or missing JSON fields, wrong nullability, filters that are not
sent, missing accessors, removed or renamed public API.

Write `REVIEW.md` with findings ordered by severity, each with file, line and the evidence.
Do not change any source file. Do not invent findings.
