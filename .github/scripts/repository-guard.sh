#!/usr/bin/env bash
set -euo pipefail

# Read NUL-delimited paths from stdin. This checks paths, not file contents or licences.
# GitHub Actions invokes it both for a synthetic forbidden path and for tracked files.
forbidden_pattern='(^|/)(Library|Temp|Obj|Build|Builds|Logs|UserSettings|MemoryCaptures|Recordings|OriginalAssets|SourceGameData|ROMs|ISOs)(/|$)|\.(iso|cue|pak|wad|zip|7z|rar|tar|tgz|unitypackage)$|(^|/)\.env(\.|$)|\.(pfx|p12|key)$'
failed=0
while IFS= read -r -d '' path; do
  if printf '%s\n' "$path" | grep -Eiq "$forbidden_pattern"; then
    printf 'Forbidden tracked path: %s\n' "$path" >&2
    failed=1
  fi
done
exit "$failed"
