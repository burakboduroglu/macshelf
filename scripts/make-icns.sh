#!/usr/bin/env bash
# Rebuilds assets/MacShelf.icns from assets/macshelf-icon.svg.
#
# The .icns is committed because scripts/build.sh copies it straight into the
# bundle and CI asserts it is there — so a mark change is not shipped until this
# has been run and the result committed.
#
# Needs rsvg-convert (brew install librsvg); iconutil ships with macOS.
set -euo pipefail
cd "$(dirname "$0")/.."

command -v rsvg-convert >/dev/null || { echo "rsvg-convert missing: brew install librsvg" >&2; exit 1; }

SET=$(mktemp -d)/MacShelf.iconset
mkdir -p "$SET"

# The names are fixed by iconutil; anything else is silently ignored.
for spec in "16:16x16" "32:16x16@2x" "32:32x32" "64:32x32@2x" \
            "128:128x128" "256:128x128@2x" "256:256x256" "512:256x256@2x" \
            "512:512x512" "1024:512x512@2x"; do
  px="${spec%%:*}"; name="${spec#*:}"
  rsvg-convert -w "$px" -h "$px" assets/macshelf-icon.svg -o "$SET/icon_$name.png"
done

iconutil -c icns "$SET" -o assets/MacShelf.icns
rm -rf "$(dirname "$SET")"
echo "assets/MacShelf.icns rebuilt from assets/macshelf-icon.svg"
