#!/bin/sh
# Builds the command and puts the binary where the site serves it from.
set -eu
cd "$(dirname "$0")/.."
(cd cli && blood test && blood build --release -o ../site/dist/transfuse-macos-arm64)
