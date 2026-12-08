#!/usr/bin/env bash
# build-turn.sh: two slots, low priority, 4 jobs each.
export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-4}"
dir="${BUILD_TURN_DIR:-/tmp}"
for slot in 1 2; do
  exec {fd}>"$dir/build-turn.$slot.lock"
  if flock -n "$fd"; then exec nice -n 10 cargo "$@"; fi
  exec {fd}>&-
done
echo "build-turn: waiting for a build slot..."
exec {fd}>"$dir/build-turn.1.lock"; flock "$fd"; exec nice -n 10 cargo "$@"
