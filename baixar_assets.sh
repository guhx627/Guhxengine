#!/bin/sh
# Assets da port, sem alteracao. Rode na pasta do Project.xml.
set -e
[ -d assets ] && { echo "assets/ ja existe"; exit 0; }
tmp=$(mktemp -d)
git clone --depth 1 https://github.com/ryzen-x7/Psych-Engine-1.0.4-Mobile "$tmp/port"
cp -r "$tmp/port/assets" .
