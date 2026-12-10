# App and service usage events

Implement these Cloud Foundry v3 endpoints in the Java client. Use the `v3-endpoint` skill.

- `GET /app_usage_events/{guid}`
- `GET /app_usage_events`
- `POST /app_usage_events/actions/destructively_purge_all_and_reseed`
- `GET /service_usage_events/{guid}`
- `GET /service_usage_events`
- `POST /service_usage_events/actions/destructively_purge_all_and_reseed`

New areas `appusageevents` and `serviceusageevents`, accessors `appUsageEventsV3()` and `serviceUsageEventsV3()`.
The purge endpoints are destructive: say so in their Javadoc.

You cannot ask questions. Where something is unclear, choose the option closest to the existing code and
write it down in your final report. If an endpoint is already implemented, say so and move on.
Earlier tasks of tonight may already have changed this code: build on it.
