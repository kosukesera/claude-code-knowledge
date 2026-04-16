#!/usr/bin/env bash
# Setup script for claude-code-knowledge
# Creates symlinks in ~/.claude/skills/ so skills are available from any project.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="${HOME}/.claude/skills"

echo "Claude Code Knowledge Base — Setup"
echo "==================================="
echo "Repo:   $REPO_DIR"
echo "Target: $SKILLS_DIR"
echo ""

# Ensure skills directory exists
mkdir -p "$SKILLS_DIR"

# Skills to install
SKILLS=(md-review cc-update)

for skill in "${SKILLS[@]}"; do
  src="$REPO_DIR/skills/$skill"
  dest="$SKILLS_DIR/$skill"

  if [ ! -d "$src" ]; then
    echo "SKIP: $src not found"
    continue
  fi

  # Remove existing (symlink or directory)
  if [ -L "$dest" ]; then
    echo "UPDATE: $skill (replacing existing symlink)"
    rm "$dest"
  elif [ -d "$dest" ]; then
    echo "UPDATE: $skill (replacing existing directory)"
    rm -rf "$dest"
  else
    echo "INSTALL: $skill"
  fi

  ln -s "$src" "$dest"
  echo "  → $dest -> $src"
done

echo ""
echo "Done! Skills available:"
for skill in "${SKILLS[@]}"; do
  if [ -L "$SKILLS_DIR/$skill" ]; then
    echo "  /$skill"
  fi
done
echo ""
echo "Usage:"
echo "  cd your-project && claude"
echo "  /md-review          # Audit CLAUDE.md"
echo "  /cc-update          # Update knowledge base"
