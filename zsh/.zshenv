. "$HOME/.cargo/env"
export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"
# OpenCode: use only native config (no CLAUDE.md files, no .claude/skills). In .zshenv so every zsh, including the
# non-interactive ones editors use to read the environment, gets it. The background service needs it separately:
# `opencode service set env OPENCODE_DISABLE_CLAUDE_CODE 1`.
export OPENCODE_DISABLE_CLAUDE_CODE=1
# Skip /etc/zshrc in shells that aren't login shells. On Fedora it runs every script in /etc/profile.d again (~45 ms), although
# the login session has already passed on the environment they set. (/etc/zshenv has already been read at this point.)
[[ -o login ]] || setopt no_global_rcs
