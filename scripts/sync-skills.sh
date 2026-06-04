#!/usr/bin/env bash
# Refresh the vendored skills in plugins/alchemy/skills/ from the canonical
# source repo (alchemyplatform/skills). The Claude Code plugin format requires
# skills to live inside the plugin, so we vendor them here.
set -euo pipefail

SRC_REPO="${ALCHEMY_SKILLS_REPO:-https://github.com/alchemyplatform/skills.git}"
SRC_REF="${ALCHEMY_SKILLS_REF:-main}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/plugins/alchemy/skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Cloning $SRC_REPO ($SRC_REF)..."
git clone --depth 1 --branch "$SRC_REF" "$SRC_REPO" "$TMP/skills" >/dev/null 2>&1

echo "Syncing skills into $DEST ..."
rm -rf "$DEST"
mkdir -p "$DEST"
cp -R "$TMP/skills/skills/." "$DEST/"

# Drop the ecosystem template placeholder so it isn't shipped as a real skill.
rm -rf "$DEST/ecosystem/TEMPLATE"

echo "Done. Vendored skills:"
ls -1 "$DEST"
