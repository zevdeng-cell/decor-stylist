#!/usr/bin/env bash
# Cross-platform installer for Codex, Claude Code, and Qoder.
# Usage: ./install.sh [--codex|--claude|--qoder|--project|--all] [--lang en|zh] [--backup]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/decor-stylist"
SKILL_NAME="decor-stylist"
LANG="en"

TARGETS=()
BACKUP=0

while [ $# -gt 0 ]; do
  case "$1" in
    --codex)   TARGETS+=("codex") ;;
    --claude)  TARGETS+=("claude") ;;
    --qoder)   TARGETS+=("qoder") ;;
    --project) TARGETS+=("project") ;;
    --all)     TARGETS+=("codex" "claude" "qoder" "project") ;;
    --lang)
      [ $# -ge 2 ] || { echo "Error: --lang requires en or zh"; exit 1; }
      LANG="$2"
      shift
      ;;
    --lang=*)  LANG="${1#*=}" ;;
    --backup)  BACKUP=1 ;;
    *) echo "Unknown argument: $1"; exit 1 ;;
  esac
  shift
done
[ ${#TARGETS[@]} -eq 0 ] && TARGETS=("codex" "claude" "qoder" "project")

case "$LANG" in
  en|zh) ;;
  *) echo "Error: --lang supports en or zh (default: en)"; exit 1 ;;
esac

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "Error: $SRC/SKILL.md was not found. Run this script from the repository root."
  exit 1
fi

install_to() {
  local dest="$1"
  if [ -d "$dest" ] && [ "$BACKUP" -eq 1 ]; then
    local bakdir
    bakdir="$(dirname "$dest")/.skill-backups"
    mkdir -p "$bakdir"
    mv "$dest" "$bakdir/${SKILL_NAME}.bak.$(date +%Y%m%d%H%M%S)"
    echo "  Previous version backed up -> $bakdir/"
  elif [ -d "$dest" ]; then
    rm -rf "$dest"
  fi
  mkdir -p "$(dirname "$dest")"
  cp -r "$SRC" "$dest"
  if [ "$LANG" = "zh" ] && [ -f "$dest/SKILL.zh-CN.md" ]; then
    cp "$dest/SKILL.zh-CN.md" "$dest/SKILL.md"
    echo "  Chinese main instructions enabled (SKILL.zh-CN.md -> SKILL.md)"
  fi
  echo "  Installed -> $dest"
}

for target in "${TARGETS[@]}"; do
  case "$target" in
    codex)
      echo "[Codex]"
      install_to "$HOME/.codex/skills/$SKILL_NAME"
      ;;
    claude)
      echo "[Claude Code]"
      install_to "$HOME/.claude/skills/$SKILL_NAME"
      ;;
    qoder)
      echo "[Qoder]"
      # Install to existing international and/or CN Qoder profiles; default to ~/.qoder.
      installed=0
      for prefix in "$HOME/.qoder" "$HOME/.qoder-cn"; do
        if [ -d "$prefix" ]; then
          install_to "$prefix/skills/$SKILL_NAME"
          installed=1
        fi
      done
      if [ "$installed" -eq 0 ]; then
        install_to "$HOME/.qoder/skills/$SKILL_NAME"
      fi
      ;;
    project)
      echo "[项目级 Qoder]（当前目录）"
      install_to "$SCRIPT_DIR/.qoder/skills/$SKILL_NAME"
      ;;
  esac
done

echo ""
echo "================ Installation complete ================"
echo "Open a new session and confirm that decor-stylist appears in the skills list."
echo "Example: attach a patio photo and ask for a locally shoppable birthday setup."
echo "========================================================="
