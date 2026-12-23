#!/usr/bin/env bash
# Download every file in expected.tsv from its npm package into fixtures/, and check its SHA-256.
# Needs: node, npm, tar, sha256sum, network. Takes under a minute.
set -euo pipefail
cd "$(dirname "$0")"; mkdir -p fixtures
one() {
  local spec=${1#pkg:npm/} dir tmp; spec=${spec/#%40/@}; dir=fixtures/${spec//[@\/]/_}; tmp=$(mktemp -d)
  (cd "$tmp" && npm pack --silent "$spec" > /dev/null && mkdir p && tar xzf ./*.tgz -C p --strip-components=1)
  mkdir -p "$dir"; cp "$tmp/p/$2" "$dir/"; rm -rf "$tmp"
  echo "$3  $dir/$(basename "$2")" | sha256sum --quiet -c -
}
export -f one
tail -n +2 expected.tsv | xargs -P 12 -L 1 bash -c 'one "$0" "$1" "$2"'
# Banners that name no package. Nothing should be reported for these.
mkdir -p fixtures/no-package
echo '/*! This file is auto-generated */' > fixtures/no-package/wordpress.min.js
echo '/*! For license information please see app.min.js.LICENSE.txt */' > fixtures/no-package/webpack.min.js
echo "$(find fixtures -name '*min.js' | wc -l) files in fixtures/"
