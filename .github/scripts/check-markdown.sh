#!/usr/bin/env bash
# Lint exactly the tracked Markdown inventory; an empty/partial run is an error.
set -euo pipefail

if [[ $# -gt 1 || ( $# -eq 1 && "$1" != "--self-test" ) ]]; then
  echo 'Usage: bash .github/scripts/check-markdown.sh [--self-test]' >&2
  exit 2
fi

cd "$(git rev-parse --show-toplevel)"
tmp="$(mktemp -d)"
fixture=''
fixture_dir=''
cleanup() {
  if [[ -n "$fixture" ]]; then rm -f -- "$fixture"; fi
  if [[ -n "$fixture_dir" ]]; then rmdir -- "$fixture_dir"; fi
  rm -rf -- "$tmp"
}
trap cleanup EXIT

lint_tracked() {
  local path pattern char i status actual
  local -a paths=() patterns=()

  # NUL-delimited paths include spaces and hidden/nested directories.
  git ls-files --deduplicate -z -- ':(icase)*.md' ':(icase)*.markdown' > "$tmp/paths" || return 2
  mapfile -d '' -t paths < "$tmp/paths" || return 2
  if (( ${#paths[@]} == 0 )); then
    echo 'No tracked Markdown files found; refusing an empty lint run.' >&2
    return 2
  fi

  # CLI arguments are globs. Escape metacharacters and prefix ./ so each
  # tracked path is a literal positive pattern, never an exclusion or option.
  for path in "${paths[@]}"; do
    pattern='./'
    for ((i=0; i<${#path}; i++)); do
      char="${path:i:1}"
      case "$char" in
        '['|']'|'('|')'|'{'|'}'|'?'|'*'|'!'|'+'|'@'|'\') pattern+="\\$char" ;;
        *) pattern+="$char" ;;
      esac
    done
    patterns+=("$pattern")
  done

  printf 'Tracked Markdown files: %s\n' "${#paths[@]}"
  status=0
  npx --yes markdownlint-cli2@0.24.0 "${patterns[@]}" > "$tmp/lint.log" 2>&1 || status=$?
  cat "$tmp/lint.log"

  # Check the CLI's actual input count, not just its exit status.
  actual="$(sed -nE 's/^Linting:[[:space:]]+([0-9]+)[[:space:]]+file.*$/\1/p' "$tmp/lint.log")"
  if [[ "$actual" != "${#paths[@]}" ]]; then
    printf 'Markdownlint coverage mismatch: expected %s, actual %s\n' "${#paths[@]}" "${actual:-unknown}" >&2
    return 2
  fi
  printf 'Markdownlint coverage: %s/%s tracked files.\n' "$actual" "${#paths[@]}"
  return "$status"
}

# A successful positive run is required before the controlled negative test.
lint_tracked

if [[ "$#" -eq 1 ]]; then
  # Use an isolated copy of the index; the caller's index is never changed.
  cp -- "$(git rev-parse --git-path index)" "$tmp/fixture.index"
  export GIT_INDEX_FILE="$tmp/fixture.index"
  fixture_dir="$(mktemp -d docs/.markdownlint-ci-check.XXXXXX)"
  fixture="$fixture_dir/invalid-heading.md"
  printf '# Markdownlint coverage fixture\n\n### Skipped heading level\n' > "$fixture"
  git add -f -- "$fixture"

  status=0
  lint_tracked || status=$?
  if [[ "$status" -ne 1 ]] || ! grep -F "$fixture:" "$tmp/lint.log" | grep -F 'MD001' > /dev/null; then
    echo 'Negative test failed: expected MD001 for the nested tracked fixture (lint exit 1).' >&2
    exit 1
  fi
  echo 'Negative test passed: nested tracked fixture was detected by MD001; removing fixture.'
fi
