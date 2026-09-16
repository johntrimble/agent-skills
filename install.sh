#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$(dirname "$(realpath "$0")")"
SOURCE="$(realpath "$BASE_DIR/skills")"

mkdir -p "$HOME/.agents/skills"
mkdir -p "$HOME/.claude/skills"

for skill in "$SOURCE"/*; do
    [ -d "$skill" ] || continue

    name="$(basename "$skill")"

    ln -sfn "$skill" "$HOME/.agents/skills/$name"
    ln -sfn "$skill" "$HOME/.claude/skills/$name"
done
