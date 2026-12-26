#!/usr/bin/env sh
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
if [ -n "${GRADLE_USER_HOME:-}" ]; then CACHE="$GRADLE_USER_HOME"; else export GRADLE_USER_HOME="$APP_HOME/.gradle-user-home"; CACHE="$GRADLE_USER_HOME"; fi
VERSION=8.9
DIST="$CACHE/wrapper/dists/gradle-$VERSION-bin/local-ai-assistant"
if [ ! -x "$DIST/gradle-$VERSION/bin/gradle" ]; then
  mkdir -p "$DIST"
  ARCHIVE="$DIST/gradle.zip"
  if command -v curl >/dev/null 2>&1; then curl -fL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$ARCHIVE"; else wget "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -O "$ARCHIVE"; fi
  unzip -q -o "$ARCHIVE" -d "$DIST"
  rm -f "$ARCHIVE"
fi
exec "$DIST/gradle-$VERSION/bin/gradle" -p "$APP_HOME" "$@"


