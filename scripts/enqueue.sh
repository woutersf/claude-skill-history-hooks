#!/usr/bin/env bash
# Hook entry point. Appends the hook payload to the claude-history queue and
# returns at once; a detached worker does the indexing. Never fails a session.
if command -v claude-history >/dev/null 2>&1; then
  claude-history enqueue 2>/dev/null
elif [ -x "$HOME/.local/bin/claude-history" ]; then
  "$HOME/.local/bin/claude-history" enqueue 2>/dev/null
fi
exit 0
