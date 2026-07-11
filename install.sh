#!/usr/bin/env sh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CODEX_HOME_DIR=${CODEX_HOME:-"$HOME/.codex"}
PET_DIR="$CODEX_HOME_DIR/pets/iuno"

if [ ! -f "$SCRIPT_DIR/pet.json" ] || [ ! -f "$SCRIPT_DIR/spritesheet.webp" ]; then
  echo "pet.json or spritesheet.webp is missing from the repository." >&2
  exit 1
fi

mkdir -p "$PET_DIR"
cp "$SCRIPT_DIR/pet.json" "$PET_DIR/pet.json"
cp "$SCRIPT_DIR/spritesheet.webp" "$PET_DIR/spritesheet.webp"

echo "Installed 尤诺 / Iuno to $PET_DIR"
echo "Restart Codex to load the pet."
