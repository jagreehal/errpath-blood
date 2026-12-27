#!/bin/sh
# Copies the Blood compiler's parser into vendor/, renaming namespace blood to bsyntax.
# Usage: ./vendor.sh v0.0.25   (shim.blood is hand-written and left alone)
set -eu
tag=${1:?usage: ./vendor.sh vX.Y.Z}
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --depth 1 --branch "$tag" --filter=blob:none --sparse https://github.com/anomalyco/blood.git "$tmp/blood"
cd "$tmp/blood"
git sparse-checkout set compiler/syntax
out="$here/vendor/bsyntax"
mkdir -p "$out"
find "$out" -name '*.blood' ! -name shim.blood -delete
cd compiler/syntax
for f in surface.blood surface/companion.blood parse.blood parse_foreign.blood $(find parse -name '*.blood'); do
    mkdir -p "$out/$(dirname "$f")"
    sed -e 's/^namespace blood;/namespace bsyntax;/' -e 's/\([^A-Za-z0-9_.]\)blood\./\1bsyntax./g' "$f" > "$out/$f"
done
cp "$tmp/blood/LICENSE" "$out/LICENSE"
echo "vendored $tag"
