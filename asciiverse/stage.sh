#!/bin/sh
# Lays out the av archive in stage/: the start script at the top, and the
# game in lib/ with the data it reads at run time. Image/ is left out: it
# is only for the SDL version.
set -eu
# Windows: sh asciiverse/stage.sh <target> after asciiverse/build-windows.sh;
# gharena.exe at the top is the start program (asciiverse/gharena-win.pas).
rm -rf stage && mkdir -p stage/lib
if [ -n "${1:-}" ]; then
  cp "build/win/$1/gharena-start.exe" stage/gharena.exe
  cp "build/win/$1/gharena.exe" stage/lib/gharena.exe
else
  cp asciiverse/gharena stage/gharena
  cp gharena stage/lib/
fi
cp -R GameData Series Design doc stage/lib/
cp license.txt readme.md history.txt PATCHES.md stage/
