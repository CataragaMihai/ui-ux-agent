#!/usr/bin/env bash
# Install the UI/UX agent into Claude Code (~/.claude/agents and ~/.claude/skills).
# Usage: ./install.sh            install, keep any skill you already have
#        ./install.sh --force    replace existing ones (old copies are backed up first)
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
FORCE=0
[ "${1:-}" = "--force" ] && FORCE=1
BACKUP="$DEST/backups/ui-ux-agent-$(date +%Y%m%d-%H%M%S)"

installed=0; skipped=(); replaced=0
mkdir -p "$DEST/agents" "$DEST/skills"

copy() { # $1 = path relative to the repo (agents/x.md or skills/x)
  local rel="$1" target="$DEST/$1"
  if [ -e "$target" ]; then
    if [ "$FORCE" = 1 ]; then
      mkdir -p "$BACKUP/$(dirname "$rel")"
      mv "$target" "$BACKUP/$rel"
      replaced=$((replaced + 1))
    else
      skipped+=("$rel"); return
    fi
  fi
  cp -R "$SRC/$rel" "$target"
  installed=$((installed + 1))
}

copy agents/ui-ux.md
for dir in "$SRC"/skills/*/; do copy "skills/$(basename "$dir")"; done

echo "Installed $installed item(s) into $DEST."
[ "$replaced" -gt 0 ] && echo "Replaced $replaced; old copies are in $BACKUP."
if [ "${#skipped[@]}" -gt 0 ]; then
  echo "Kept your existing copy of ${#skipped[@]} item(s): ${skipped[*]}"
  echo "Run ./install.sh --force to replace them with this bundle's versions."
fi

command -v python3 >/dev/null || echo "Note: python3 not found; the ui-ux-pro-max font/palette search needs it."
echo "Restart Claude Code, then type /ui-ux."
