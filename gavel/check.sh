#!/usr/bin/env bash
# gavel/check.sh — runs the site checks of the root check.sh for ./build.sh. Rules: AGENTS.md ## Project Rules
#
# Usage: gavel/check.sh before|after TIER
#   default  after: ./check.sh on every entry changed since the latest tag, links fetched
#   release  after: the prep gate: changed entries with links, the whole site offline,
#            and no open "Link sweep" issue
# Each before call does nothing.
# Exit: 0 when the checks pass, 1 when one fails, 2 for an unknown call or tier.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 2

release_gate() {
  local rc=0 last num
  last=$(./check.sh 2>&1 | tail -n 1)
  printf 'release entries:    %s\n' "${last:-no result}"
  [ "$last" = "failing entries: 0" ] || rc=1
  last=$(./check.sh --no-net --all 2>&1 | tail -n 1)
  printf 'whole site offline: %s\n' "${last:-no result}"
  [ "$last" = "failing entries: 0" ] || rc=1
  if ! num=$(gh issue list --state open --search '"Link sweep" in:title' --json number,title \
    --jq '.[] | select(.title=="Link sweep") | .number' 2>/dev/null); then
    printf 'link sweep issue:   gh failed\n'
    return 1
  fi
  num=$(printf '%s\n' "$num" | head -n 1)
  if [ -n "$num" ]; then printf 'link sweep issue:   #%s open\n' "$num"; rc=1; else printf 'link sweep issue:   none open\n'; fi
  return "$rc"
}

when="${1:-}"
tier="${2:-}"
case "$when" in
  before | after) ;;
  *) printf 'gavel/check.sh: unknown call %s; use before or after\n' "${when:-(none)}" >&2; exit 2 ;;
esac
case "$tier" in
  default) [ "$when" = before ] || ./check.sh ;;
  release) [ "$when" = before ] || release_gate ;;
  *) printf 'gavel/check.sh: unknown tier %s; use default or release\n' "${tier:-(none)}" >&2; exit 2 ;;
esac
