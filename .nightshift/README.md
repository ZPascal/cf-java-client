# Nightshift: complete the v3 client

Task files for [nightshift](https://github.com/muto-io/nightshift) that add the CAPI v3 endpoints
the Java client is still missing: 55 routes, compared with `cloud_controller_ng` b90d4f8 (2026-12-09).
They cover the client and reactor modules only, not the v2 to v3 move in `cloudfoundry-operations`.

## Once

```bash
git clone https://github.com/muto-io/nightshift ~/nightshift
python3 -c 'import yaml'                      # needed; on Ubuntu: apt install python3-yaml
~/nightshift/sandbox/build.sh                 # base image
.nightshift/sandbox/build.sh                  # adds JDK, Maven, dependencies, API docs
cp .nightshift/env.example .nightshift/.env   # fill in, then chmod 600
```

## Each evening

Run from the repository root. Queue **one** night at a time.

```bash
set -a; . .nightshift/.env; set +a
python3 -m nightshift validate .nightshift/jobs/night-1.yaml
python3 -m nightshift submit   .nightshift/jobs/night-1.yaml
python3 -m nightshift cron-line --at 22:47    # prints a crontab line; add it with crontab -e
```

To start right away instead: `python3 -m nightshift run .nightshift/jobs/night-1.yaml`.

## Each morning

```bash
python3 -m nightshift report
.nightshift/apply.sh .nightshift/runs/<id>
```

Read the `night-N-review` job's `workspace/REVIEW.md`, then **commit before queueing the next night**:
the next night works on your checkout, and nights touch shared files such as `CloudFoundryClient`.

## Plan

| Night | Jobs |
|---|---|
| 1 | usage events, environment variable groups and info, plan visibility, org and space leftovers |
| 2 | route sharing, service instance details and stack apps, sidecars, revisions |
| 3 | droplets and packages, builds, deployments and tasks, apps and processes, route policies |

Night 1 expects the changes of PR 1486 (space features, organization rename, roles by username) to
be in the checkout.

## Good to know

- Jobs of a night are a chain. If one fails, the ones after it are skipped. `resume` reruns them.
- Cost cap is $36 per night. Real cost is unknown until the first run.
- A passing job means: a reactor test exists for each listed route, all tests and the format check
  pass. It does not mean the payloads are right. Tests use fixtures the agent wrote.
