#!/usr/bin/env bash
# Apply the patches of a run, in job order, to the working tree. Stops at the first conflict.
# Usage: .nightshift/apply.sh .nightshift/runs/<id>
set -euo pipefail
[ $# -eq 1 ] || { echo "usage: $0 <run directory>" >&2; exit 2; }
run="$(cd "$1" && pwd)"
cd "$(dirname "$0")/.."
python3 - "$run" <<'PY' | while read -r job; do
import json, sys, yaml
run = sys.argv[1]
state = json.load(open(f"{run}/state.json"))["jobs"]
for job in yaml.safe_load(open(f"{run}/plan.yaml"))["jobs"]:
    if not job["id"].endswith("-review") and state[job["id"]]["status"] == "succeeded":
        print(job["id"])
PY
    patch="$run/jobs/$job/changes.patch"
    [ -s "$patch" ] || continue
    echo "applying $job"
    git apply --3way "$patch"
done
