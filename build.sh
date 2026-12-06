#!/bin/sh
# Package the widget as a .plasmoid (a zip of package/) for the KDE Store.
set -e
cd "$(dirname "$0")"
version=$(python3 -c 'import json; print(json.load(open("package/metadata.json"))["KPlugin"]["Version"])')
mkdir -p dist
out="dist/app-stack-$version.plasmoid"
rm -f "$out"
(cd package && zip -qr "../$out" .)
echo "$out"
