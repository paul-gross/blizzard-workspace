#!/bin/sh
# Runs a feature env's hub and gives it what a bare env needs to ingest and land.
#
# The hub holds its forge as store records, not environment variables, and refuses to
# start while BZ_FORGE_URL or a [[work_source]] block is set. So once the daemon
# answers, this applies the env shell, `blizzard-mock/fixtures/env/shell.yaml`: the mock
# forge on BZ_FORGE_PORT, its credential, and a work source and a repository per toy repo,
# linked to the tenant's `default` project. An apply creates what is missing and never
# writes over a record, so every `up` repeats it: a deleted record comes back, and one
# edited through the product stays as edited, is named in the apply's report, and makes
# the apply exit 3.
#
# It also raises the hub's runner offline cutoff to four hours, so a fixture's online
# runners, which never heartbeat, do not read offline within minutes.
#
# Runs with cwd at the env's blizzard worktree (the hub service's `cwd`).
set -eu

uv run blizzard hub init "$BZ_HUB_RUNTIME"

uv run blizzard hub host --dir "$BZ_HUB_RUNTIME" --host 127.0.0.1 --port "$BZ_HUB_PORT" &
hub=$!
trap 'kill "$hub" 2>/dev/null' INT TERM HUP

tries=0
until curl -sf "${BZ_HUB_URL}/api/health" >/dev/null 2>&1; do
    kill -0 "$hub" 2>/dev/null || { wait "$hub"; exit $?; }
    tries=$((tries + 1))
    if [ "$tries" -ge 240 ]; then
        echo "hub-host: hub never answered ${BZ_HUB_URL}/api/health; env shell not applied" >&2
        break
    fi
    sleep 0.5
done

# Neither step can take the hub down: each failure is logged and the hub keeps serving.
if [ "$tries" -lt 240 ]; then
    ../blizzard-mock/.venv/bin/blizzard-mock-data fixture apply ../blizzard-mock/fixtures/env/shell.yaml \
        --env "$WINTER_ENV" \
        || echo "hub-host: env shell apply exited $?; its report names what it did not apply" >&2
    uv run blizzard hub admin settings set runner_offline_after_seconds 14400 --hub-url "$BZ_HUB_URL" >/dev/null \
        || echo "hub-host: runner offline cutoff not set" >&2
fi

wait "$hub"
