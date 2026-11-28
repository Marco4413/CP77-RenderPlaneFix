#!/bin/bash

set -xe

MOD_VERSION="$( git describe --tags --abbrev=0 --match='v*' | sed s/^v// )"

BASE='./build'
ARTIFACT_DIR="./artifact"

CET_TARGET="./$BASE/bin/x64/plugins/cyber_engine_tweaks/mods/RenderPlaneFix"

mkdir -p "$ARTIFACT_DIR"
mkdir -p "$CET_TARGET"

CET_FILES=( 'init.lua' 'BetterUI.lua' 'Enum.lua' 'README.md' 'LICENSE.md' )
for file in "${CET_FILES[@]}"; do
    cp "$file" "$CET_TARGET"
done

mkdir -p "$CET_TARGET/data"
echo 'Thank you.' > "$CET_TARGET/data/PLEASE_VORTEX_DONT_IGNORE_THIS_FOLDER"

7z a -mx9 -r -- "$ARTIFACT_DIR/RenderPlaneFix-$MOD_VERSION.zip" "./$BASE/bin"
