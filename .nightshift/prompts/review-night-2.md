# Review tonight's work

Review the v3 client code for these endpoints, added tonight:

- `POST /routes/{guid}/relationships/shared_spaces`
- `DELETE /routes/{guid}/relationships/shared_spaces/{space_guid}`
- `GET /routes/{guid}/relationships/shared_spaces`
- `PATCH /routes/{guid}/relationships/space`
- `PATCH /routes/{guid}/destinations/{destination_guid}`
- `GET /service_instances/{guid}/relationships/shared_spaces/usage_summary`
- `GET /service_instances/{guid}/permissions`
- `GET /stacks/{guid}/apps`
- `POST /apps/{guid}/sidecars`
- `GET /sidecars/{guid}`
- `GET /processes/{guid}/sidecars`
- `GET /apps/{guid}/sidecars`
- `PATCH /sidecars/{guid}`
- `DELETE /sidecars/{guid}`
- `GET /apps/{guid}/revisions`
- `GET /apps/{guid}/revisions/deployed`
- `GET /revisions/{guid}`
- `GET /revisions/{guid}/environment_variables`
- `PATCH /revisions/{guid}`

Compare each request and response type with the API reference in `/opt/capi` (presenters and messages first).
Look for: wrong paths or verbs, misspelled or missing JSON fields, wrong nullability, filters that are not
sent, missing accessors, removed or renamed public API.

Write `REVIEW.md` with findings ordered by severity, each with file, line and the evidence.
Do not change any source file. Do not invent findings.
