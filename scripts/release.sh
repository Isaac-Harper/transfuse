#!/bin/sh
# Puts the binaries where the site serves them from: macOS built here, Linux from CI.
set -eu
cd "$(dirname "$0")/.."
(cd cli && blood test && blood build --release -o ../site/dist/transfuse-macos-arm64)

git diff --quiet HEAD -- cli || { echo "commit and push cli/ first: CI builds Linux from it" >&2; exit 1; }
commit=$(git log -1 --format=%H -- cli .github/workflows/linux.yml)
run=$(gh run list --workflow linux.yml --status success --limit 20 --json databaseId,headSha \
    --jq '.[] | "\(.databaseId) \(.headSha)"' | while read -r id sha; do
    if git merge-base --is-ancestor "$commit" "$sha"; then echo "$id"; break; fi
done)
[ -n "$run" ] || { echo "no successful Linux build of the current cli/ yet" >&2; exit 1; }
downloads=$(mktemp -d)
gh run download "$run" --dir "$downloads"
for arch in x86_64 aarch64; do
    cp "$downloads/transfuse-linux-$arch/transfuse-linux-$arch" site/dist/
    chmod +x "site/dist/transfuse-linux-$arch"
done
