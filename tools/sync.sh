#!/bin/bash
# Install Tuntunly workflow skills as symlinks into your AI coding agent(s) so updates follow `git pull`.
#
# Usage:
#   ./tools/sync.sh                     # default: install into Claude Code (~/.claude/skills)
#   ./tools/sync.sh --claude            # Claude Code ($CLAUDE_CONFIG_DIR/skills)
#   ./tools/sync.sh --codex             # OpenAI Codex ($CODEX_CONFIG_DIR/skills)
#   ./tools/sync.sh --gemini            # Gemini / Antigravity ($GEMINI_CONFIG_DIR/skills)
#   ./tools/sync.sh --cursor            # Cursor ($CURSOR_CONFIG_DIR/skills)
#   ./tools/sync.sh --all               # install into all four agent configs above
#   ./tools/sync.sh --dry-run [--all]   # preview actions without modifying files
#
# Non-symlink folders with matching names are backed up safely (never deleted).

set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

USE_CLAUDE=0
USE_CODEX=0
USE_GEMINI=0
USE_CURSOR=0

if [ "$#" -eq 0 ]; then
  USE_CLAUDE=1
fi

for arg in "$@"; do
  case "$arg" in
    --claude) USE_CLAUDE=1 ;;
    --codex) USE_CODEX=1 ;;
    --gemini) USE_GEMINI=1 ;;
    --cursor) USE_CURSOR=1 ;;
    --all) USE_CLAUDE=1; USE_CODEX=1; USE_GEMINI=1; USE_CURSOR=1 ;;
    --dry-run) DRY_RUN=1 ;;
    -h|--help)
      sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "Unknown option: $arg (run ./tools/sync.sh --help)" >&2
      exit 1
      ;;
  esac
done

# Default to Claude if user only passed --dry-run
if [ "$USE_CLAUDE" -eq 0 ] && [ "$USE_CODEX" -eq 0 ] && [ "$USE_GEMINI" -eq 0 ] && [ "$USE_CURSOR" -eq 0 ]; then
  USE_CLAUDE=1
fi

# Initialize Remotion skills submodule when present in .gitmodules (best-effort offline safe)
if [ "$DRY_RUN" -eq 0 ] && [ -d "$REPO/.git" ] && [ -f "$REPO/.gitmodules" ]; then
  git -C "$REPO" submodule update --init -q external/remotion-skills >/dev/null 2>&1 || true
fi

install_into() {
  local label="$1"
  local cfg_dir="$2"
  local dest="$cfg_dir/skills"
  local bk="$cfg_dir/skills-backup/$STAMP"
  local count=0

  echo "==> $label ($dest)"
  [ "$DRY_RUN" -eq 1 ] || mkdir -p "$dest"

  link_skill() {
    local src="${1%/}"
    local name
    name="$(basename "$src")"
    [ -f "$src/SKILL.md" ] || return 0
    if [ "$DRY_RUN" -eq 1 ]; then
      echo "  [dry-run] symlink $dest/$name -> $src"
    else
      if [ -e "$dest/$name" ] && [ ! -L "$dest/$name" ]; then
        mkdir -p "$bk"
        mv "$dest/$name" "$bk/"
        echo "  backup   $name -> $bk/$name"
      fi
      ln -sfn "$src" "$dest/$name"
      echo "  symlink  $name"
    fi
    count=$((count + 1))
  }

  for d in "$REPO"/claude/*/; do
    [ -d "$d" ] && link_skill "$d"
  done

  if [ -d "$REPO/external/remotion-skills/skills" ]; then
    for d in "$REPO"/external/remotion-skills/skills/*/; do
      [ -d "$d" ] && link_skill "$d"
    done
  fi

  echo "    Installed $count skills for $label."
}

if [ "$USE_CLAUDE" -eq 1 ]; then
  install_into "Claude Code" "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
fi
if [ "$USE_CODEX" -eq 1 ]; then
  install_into "Codex" "${CODEX_CONFIG_DIR:-$HOME/.codex}"
fi
if [ "$USE_GEMINI" -eq 1 ]; then
  install_into "Gemini / Antigravity" "${GEMINI_CONFIG_DIR:-$HOME/.gemini}"
fi
if [ "$USE_CURSOR" -eq 1 ]; then
  install_into "Cursor" "${CURSOR_CONFIG_DIR:-$HOME/.cursor}"
fi

echo
echo "Done. Point your AI agent to $REPO/AGENTS.md to start a project."
