startTime=$(date +%s%3N)
. "$HOME/.cargo/env"
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"
# OpenCode: use only native config (no CLAUDE.md files, no .claude/skills). In .zshenv so every zsh, including the
# non-interactive ones editors use to read the environment, gets it. The background service needs it separately:
# `opencode service set env OPENCODE_DISABLE_CLAUDE_CODE 1`.
export OPENCODE_DISABLE_CLAUDE_CODE=1
finishTime=$(date +%s%3N)
execTime=$((finishTime - startTime))
echo "zshenv startup took ${execTime}ms"
