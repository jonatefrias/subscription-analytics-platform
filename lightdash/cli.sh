#!/bin/sh
# Runs the pinned Lightdash CLI from the dbt project directory, with the local instance's settings.
# LIGHTDASH_CLI can point at the standalone binary (CI uses it: installing the npm package takes
# minutes on a cold runner); otherwise the same version runs through npx.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
[ -f "$ROOT/lightdash/.env" ] && set -a && . "$ROOT/lightdash/.env" && set +a
export LAKE_DIR="${LAKE_DIR:-$ROOT/data/lake}" DBT_PROFILES_DIR="$ROOT/transform" CI=true PATH="$ROOT/.venv/bin:$PATH"
cd "$ROOT/transform"
if [ -n "$LIGHTDASH_CLI" ]; then
    exec "$LIGHTDASH_CLI" "$@"
fi
exec npx -y @lightdash/cli@3.434.0 "$@"
