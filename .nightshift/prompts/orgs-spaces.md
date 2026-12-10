# Organization and space leftovers

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /spaces/{guid}/features`
- `POST /spaces/{guid}/manifest_diff`
- `GET /spaces/{guid}/usage_summary`
- `GET /spaces/{guid}/users`
- `GET /organizations/{guid}/users`

Extend `OrganizationsV3` and `SpacesV3`. `SpacesV3.getFeature` and `updateFeature` already exist: add only the list.
The manifest diff request body is YAML, like `applyManifest`.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
