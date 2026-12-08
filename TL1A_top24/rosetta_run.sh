#!/usr/bin/env bash
set -euo pipefail
id=$1
interface=$2
tmp=$(mktemp -d "scores/.$id.XXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
"${ROSETTA_INTERFACE_ANALYZER:-InterfaceAnalyzer}" @protocol.flags -interface "$interface" -s "pdb/$id.pdb" -out:file:score_only "$tmp/result.sc" > "logs/$id.log" 2>&1
test "$(grep -c '^SCORE:' "$tmp/result.sc")" = 2
mv "$tmp/result.sc" "scores/$id.sc"
