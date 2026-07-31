#!/usr/bin/env bash
set -euo pipefail

repo=$(cd "$(dirname "$0")" && pwd -P)
stamp=$(date +%Y%m%d%H%M%S)

link() {
  local src=$1 dst=$2
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ]; then
    [ "$(readlink "$dst")" = "$src" ] && return
    rm "$dst"
  elif [ -e "$dst" ]; then
    mv "$dst" "$dst.bak.$stamp"
  fi
  ln -s "$src" "$dst"
}

link "$repo/AGENTS.md" "$HOME/.pi/agent/AGENTS.md"
link "$repo/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link "$repo/pi/settings.json" "$HOME/.pi/agent/settings.json"
link "$repo/claude/settings.json" "$HOME/.claude/settings.json"

mkdir -p "$HOME/.agents/skills" "$HOME/.claude/skills"
for skill in "$repo"/skills/*; do
  [ -d "$skill" ] || continue
  name=$(basename "$skill")
  link "$skill" "$HOME/.agents/skills/$name"
  link "$skill" "$HOME/.claude/skills/$name"
done

echo "installed agent config from $repo"
