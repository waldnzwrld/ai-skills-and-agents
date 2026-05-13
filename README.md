# ai-skills-and-agents

This repository holds portable **agent definitions** and **shared skills** you can treat like dotfiles: clone it on a machine, run one installer, and your Claude, Copilot, and Cursor homes each get the same agents plus a unified skill library.

## What lives here

- **`agent-skills/`** — Skill packs (markdown instructions, hooks metadata, and so on) used across tools. The installer **copies** this tree to `~/.agent-skills` and also **copies** the same tree into each tool’s `~/.*/skills/` directory so every tool has real files (not symlinks).
- **`claude/`**, **`copilot/`**, **`cursor/`** — Each contains an `agents/` directory for that ecosystem. The installer **copies** each `agents/` tree into `~/.claude`, `~/.copilot`, or `~/.cursor` respectively.
- **`local/bin/`** — Helper executables meant to live in `~/.local/bin/`. The installer **copies** this directory into `~/.local/bin/` so the local helper commands are installed alongside the agent and skill files.
- **`setup.sh`** — Creates `~/.claude`, `~/.copilot`, and `~/.cursor` if needed, ensures `~/.local/bin/` exists, then syncs agents, shared skills, and local helper executables from the clone into those homes. The repository copy is left unchanged so you can pull updates and re-run the script to refresh your installs.

## How to use it

1. Clone this repository somewhere you keep dotfiles-style sources (path is up to you).
2. Ensure the script is executable (repository ships with mode `0755`):

   ```bash
   chmod 0755 setup.sh
   ```

3. From the repository root, run:

   ```bash
   ./setup.sh
   ```

Re-running `./setup.sh` after `git pull` updates the files under `~/.local/bin/`, `~/.agent-skills`, each `~/.*/skills/`, and each `~/.*/agents/` to match the repo. `rsync` is used with `--delete`, so files you removed from the repo are also removed from those destination trees (they are mirrors of the repo subtrees, not merge-only overlays).

## Requirements

- Bash (tested with 3.2+).
- `rsync` (standard on macOS and most Linux systems).
