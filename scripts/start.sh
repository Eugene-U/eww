#!/usr/bin/env bash
set -euo pipefail

WINDOWS=(bar calendar)

if [[ $# -ne 2 ]]; then
    echo "usage: $0 <monitor_name> <screen_index>" >&2
    exit 1
fi

monitor="$1"
screen="$2"

CONFIG_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
lock_file="${XDG_RUNTIME_DIR:-/tmp}/eww-start.lock"

windows=()
args=()

for window in "${WINDOWS[@]}"; do
    id="$window-$screen"

    windows+=("$window:$id")
    args+=(
        --arg "$id:monitor_name=$monitor"
        --arg "$id:screen=$screen"
    )
done

flock -x -o "$lock_file" \
    eww --config "$CONFIG_DIR" open-many "${windows[@]}" "${args[@]}"