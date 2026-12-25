#!/usr/bin/env bash
# Create a session trace from templates/trace.md.
# Usage: scripts/new-trace.sh <topic-kebab> [harness]
set -euo pipefail
TOPIC="${1:?usage: new-trace.sh <topic> [harness]}"
HARNESS="${2:-copilot}"
[[ "$TOPIC" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "topic must be kebab-case" >&2; exit 1; }
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DATE="$(date +%Y-%m-%d)"
STAMP="$(date '+%Y-%m-%d %H:%M:%S (%z)')"
FILE="$ROOT/traces/${DATE}_${HARNESS}_${TOPIC}.md"
[ -f "$FILE" ] && { echo "Trace exists: $FILE"; exit 0; }
sed -e "s|<topic>|$TOPIC|" \
    -e "s|- Date: YYYY-MM-DD|- Date: $DATE|" \
    -e "s|- Session start: .*|- Session start: $STAMP|" \
    -e "s|- Harness / model: .*|- Harness / model: $HARNESS|" \
    "$ROOT/templates/trace.md" > "$FILE"
echo "Created $FILE"
