#!/usr/bin/env bash
# Copy skills from the sibling sato-claude-plugin checkout and show what changed.
# Usage: scripts/sync-skills.sh [path-to-sato-claude-plugin]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
src="${1:-$here/../sato-claude-plugin}"
[ -d "$src/skills" ] || { echo "No skills/ in $src" >&2; exit 1; }
rsync -a --delete "$src/skills/" "$here/skills/"
git -C "$here" status --short skills/
git -C "$here" diff --stat skills/
