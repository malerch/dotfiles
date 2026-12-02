#!/bin/bash

# Poll a condition until true or timeout.
# Usage: wait_until <timeout_seconds> <description> <command...>
wait_until() {
    local timeout=$1 desc=$2
    shift 2
    local elapsed=0
    while ! "$@" >/dev/null 2>&1; do
        if (( elapsed >= timeout * 10 )); then
            echo "Timed out waiting for: $desc" >&2
            return 1
        fi
        sleep 0.1
        (( elapsed++ ))
    done
}

# --- Stop path: only needed if obs-cmd can reach a running instance ---
if obs-cmd recording status-active >/dev/null 2>&1; then
    obs-cmd recording stop
    # Wait for recording to actually stop before killing OBS
    wait_until 10 "recording to stop" \
        bash -c '! obs-cmd recording status-active >/dev/null 2>&1'
    # Ask OBS to quit cleanly, then fall back to pkill
    kill -TERM "$(pgrep -x obs)" || true
    if ! wait_until 10 "OBS to exit" bash -c '! pgrep -x obs >/dev/null'; then
        pkill -x obs
    fi
    exit 0
fi

# --- Start path ---
hyprctl dispatch 'hl.dsp.exec_cmd("obs", { workspace = "5 silent" })'

# Wait for OBS process
if ! wait_until 15 "OBS process to appear" pgrep -x obs; then
    exit 1
fi

obs-cmd recording start
