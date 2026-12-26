#!/bin/sh
# Package the module zip: ./build.sh  ->  safe-reboot-<version>.zip
set -e
cd "$(dirname "$0")"
VER=$(sed -n 's/^version=//p' module.prop)
OUT="safe-reboot-$VER.zip"
rm -f "$OUT"
zip -r -X "$OUT" module.prop icon.png action.sh service.sh customize.sh META-INF >/dev/null
echo "$OUT"
