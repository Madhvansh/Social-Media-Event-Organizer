#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

VERSION="${1:-dev}"
if [[ ! "$VERSION" =~ ^[0-9A-Za-z][0-9A-Za-z._-]*$ ]]; then
    echo "[error] version must contain only letters, numbers, dots, underscores, and hyphens" >&2
    exit 2
fi

for command_name in java javac jar; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        echo "[error] $command_name was not found on PATH; install JDK 11 or newer" >&2
        exit 1
    fi
done

APP_NAME="social-media-event-organizer"
BUNDLE_DIR_NAME="$APP_NAME-$VERSION"
DIST_DIR="$PWD/dist"
STAGE_DIR="$DIST_DIR/stage"
APP_DIR="$STAGE_DIR/$BUNDLE_DIR_NAME"
MANIFEST_FILE="$DIST_DIR/MANIFEST.MF"

rm -rf "$DIST_DIR"
mkdir -p "$APP_DIR/lib"

bash build.sh

cat > "$MANIFEST_FILE" <<EOF
Manifest-Version: 1.0
Main-Class: com.eventorganizer.Main
Class-Path: lib/flatlaf-3.4.jar
Implementation-Title: Social Media Event Organizer
Implementation-Version: $VERSION

EOF

jar --create --file "$APP_DIR/$APP_NAME.jar" --manifest "$MANIFEST_FILE" -C out .
cp lib/flatlaf-3.4.jar "$APP_DIR/lib/"
cp distribution/run.sh distribution/run.bat distribution/README.txt "$APP_DIR/"
cp CITATION.cff "$APP_DIR/"

cp "$APP_DIR/$APP_NAME.jar" "$DIST_DIR/$APP_NAME.jar"
(
    cd "$STAGE_DIR"
    jar --create --file "$DIST_DIR/$APP_NAME.zip" --no-manifest "$BUNDLE_DIR_NAME"
)

(
    cd "$DIST_DIR"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$APP_NAME.jar" "$APP_NAME.zip" > SHA256SUMS.txt
    else
        shasum -a 256 "$APP_NAME.jar" "$APP_NAME.zip" > SHA256SUMS.txt
    fi
)

rm -rf "$STAGE_DIR" "$MANIFEST_FILE"

echo "Package OK -> dist/$APP_NAME.jar"
echo "Package OK -> dist/$APP_NAME.zip"
