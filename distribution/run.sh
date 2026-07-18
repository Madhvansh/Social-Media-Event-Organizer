#!/usr/bin/env sh
set -eu

APP_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$APP_DIR"

if ! command -v java >/dev/null 2>&1; then
    echo "[error] Java 11 or newer was not found on PATH." >&2
    echo "        Install a JDK from https://adoptium.net/ and try again." >&2
    exit 1
fi

exec java -jar social-media-event-organizer.jar "$@"
