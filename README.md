# claude-skill-history-hooks

Claude Code plugin. Part 2 of 3 of the claude-history setup (see [claude-history-mcp](https://github.com/woutersf/claude-history-mcp)).

It registers four hooks: `UserPromptSubmit`, `Stop`, `PreCompact`, `SessionEnd`.
Each hook runs `claude-history enqueue`, which appends one line to a spool file
(about 6 ms) and starts a detached worker. The worker reads the new transcript
lines and writes them to a local SQLite FTS5 database. Your session never waits
for the database.

If the `claude-history` binary is missing, the hook does nothing and exits 0.

## Install

1. Install the binary: `curl -fsSL https://raw.githubusercontent.com/woutersf/claude-history-mcp/main/install.sh | sh`
2. Add the plugin:

       /plugin marketplace add woutersf/woutersf-marketplace
       /plugin install history-hooks@woutersf-marketplace

3. Install the search side too: [claude-skill-history](https://github.com/woutersf/claude-skill-history).

The database lives in `~/.claude-history/history.db` (mode 600) and holds
everything you typed, including pasted secrets. Do not share it.

## License

MIT

Made by [Frederik Wouters](https://frederikwouters.be/).

## More skills

More Claude Code plugins and skills by the same author are in the marketplace:
[woutersf/woutersf-marketplace](https://github.com/woutersf/woutersf-marketplace).
