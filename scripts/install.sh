#!/usr/bin/env bash
# Install pilotwright into a project folder.
#
# Usage:   scripts/install.sh <project-dir> [all|claude|kiro|cursor|agents] [--force]
# Example: scripts/install.sh ~/pilots/acme-sales all
#
# Writes only inside <project-dir>. Never overwrites an existing file unless --force is given.
# Never touches AWS or git.

set -euo pipefail
KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-}"; WHICH="${2:-all}"; FORCE="no"
for a in "$@"; do [ "$a" = "--force" ] && FORCE="yes"; done
if [ -z "$TARGET" ]; then echo "Usage: $0 <project-dir> [all|claude|kiro|cursor|agents] [--force]" >&2; exit 1; fi
mkdir -p "$TARGET"; TARGET="$(cd "$TARGET" && pwd)"

copy() { # src dest
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ "$FORCE" != "yes" ]; then echo "skip (exists): ${2#"$TARGET"/}"
  else cp "$1" "$2"; echo "wrote: ${2#"$TARGET"/}"; fi
}

# 1. Engine: core rules and scripts, one copy shared by every tool
while IFS= read -r -d '' f; do copy "$f" "$TARGET/.pilotwright/core/${f#"$KIT"/core/}"; done < <(find "$KIT/core" -type f -print0)
for s in check-prereqs.sh guard-deploy.sh; do copy "$KIT/scripts/$s" "$TARGET/.pilotwright/scripts/$s"; chmod +x "$TARGET/.pilotwright/scripts/$s"; done
copy "$KIT/docs/prerequisites.md" "$TARGET/.pilotwright/docs/prerequisites.md"

# 2. Project files
copy "$KIT/config/pilot.config.example.yaml" "$TARGET/pilot.config.yaml"
mkdir -p "$TARGET/inputs" "$TARGET/pilot"
GI="$TARGET/.gitignore"; touch "$GI"
for line in "*.tfstate" "*.tfstate.*" ".terraform/" "tfplan" "*.tfplan"; do grep -qxF "$line" "$GI" || echo "$line" >> "$GI"; done

# 3. Tool wrappers
want() { [ "$WHICH" = "all" ] || [ "$WHICH" = "$1" ]; }
want agents && copy "$KIT/adapters/AGENTS.md" "$TARGET/AGENTS.md"
want claude && copy "$KIT/adapters/claude/SKILL.md" "$TARGET/.claude/skills/pilotwright/SKILL.md"
want kiro   && copy "$KIT/adapters/kiro/pilotwright.md" "$TARGET/.kiro/steering/pilotwright.md"
want cursor && copy "$KIT/adapters/cursor/pilotwright.mdc" "$TARGET/.cursor/rules/pilotwright.mdc"

cat <<EOF

pilotwright installed in: $TARGET
Next:
  1. Edit pilot.config.yaml (start with deploy.mode: plan-only)
  2. Put requirements, call transcripts and notes in inputs/
  3. Run .pilotwright/scripts/check-prereqs.sh
  4. Open the project in your agent and say: "Run pilotwright on the inputs."
EOF
