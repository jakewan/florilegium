#!/usr/bin/env bash
# Scan for known vulnerabilities in every build a release ships. govulncheck
# reports only what applies to the GOOS and GOARCH it runs for, so a scan of the
# host alone would miss an advisory that affects another platform.
set -euo pipefail

# Keep equal to goos and goarch in .goreleaser.yaml.
systems=(linux darwin windows)
architectures=(amd64 arm64)

# Resolved before GOOS is set: `GOOS=windows go tool govulncheck` would build
# the scanner itself for Windows.
scanner=$(go tool -n govulncheck)

status=0
for os in "${systems[@]}"; do
  for arch in "${architectures[@]}"; do
    echo "== $os/$arch"
    GOOS=$os GOARCH=$arch CGO_ENABLED=0 "$scanner" ./... || status=1
  done
done
exit "$status"
