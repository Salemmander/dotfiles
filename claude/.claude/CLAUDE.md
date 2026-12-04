@~/.claude/local.md

- Work autonomously. Only confirm first when a change is large, ambiguous, or hard to undo
- Be concise
- Long-running or interactive commands (dev servers, `oc port-forward`, `oc exec … nbshell`, long test runs) go in a Rex tab named `Jobs` in your own session so the user can watch them, not in background shells. Reuse the tab if it exists (`rex window ls --json`), else `rex window new Jobs --focus=false -c <dir>`; add panes with `rex split -b <jobs-block> --focus=false`; read results with `rex capture`. Never create panes in, or send input to, any other tab. Close your Jobs panes when done unless the user wants them kept
- For ad-hoc Python outside a project, use `uv run --no-project --with <pkg> python ...` (`--no-project` keeps uv from creating `uv.lock`/`.venv` in the current dir)
