#!/usr/bin/env bash
# Copy shared agent-skills and per-tool agents from this repo into home directories,
# and copy every skill into each tool's ~/.*/skills directory (no symlinks).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly REPO_ROOT

die() {
  echo "setup.sh: $*" >&2
  exit 1
}

require_dir() {
  [[ -d "$1" ]] || die "missing directory: $1"
}

[[ -n "${HOME:-}" ]] || die "HOME is not set"
command -v rsync >/dev/null 2>&1 || die "rsync is required but not found in PATH"

TOOLS=(claude copilot cursor)

for tool in "${TOOLS[@]}"; do
  mkdir -p "$HOME/.$tool"
done

require_dir "$REPO_ROOT/local/bin"
mkdir -p "$HOME/.local/bin"
rsync -a --delete "$REPO_ROOT/local/bin/" "$HOME/.local/bin/"

for tool in "${TOOLS[@]}"; do
  src_agents="$REPO_ROOT/$tool/agents"
  dst_agents="$HOME/.$tool/agents"
  if [[ -d "$src_agents" ]]; then
    mkdir -p "$dst_agents"
    rsync -a --delete "$src_agents/" "$dst_agents/"
  fi
done

require_dir "$REPO_ROOT/agent-skills"
mkdir -p "$HOME/.agent-skills"
rsync -a --delete "$REPO_ROOT/agent-skills/" "$HOME/.agent-skills/"

for tool in "${TOOLS[@]}"; do
  mkdir -p "$HOME/.$tool/skills"
  rsync -a --delete "$REPO_ROOT/agent-skills/" "$HOME/.$tool/skills/"
done

echo "Setup complete: local/bin, agents, and skills copied from ${REPO_ROOT} into ${HOME} (${TOOLS[*]})"
