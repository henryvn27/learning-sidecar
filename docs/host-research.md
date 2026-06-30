# Host Research

Current reliable design: route to each host's side-channel slash command and fall back to a pasteable prompt when the runtime cannot execute slash commands programmatically.

## Codex Desktop / Codex CLI / Manager Desktop

Target command:

```text
/side <teaching prompt>
```

Assumption: Codex-style hosts may expose side chat through slash commands in desktop/TUI. When command execution is not exposed to tools, Learning Sidecar emits the exact `/side ...` prompt for the user or parent agent to paste.

Implementation rule:

- Desktop first: try host command bridge if available.
- TUI fallback: print `/side ...`.
- Never block worker progress waiting for side chat to open.

## Claude Code Desktop / TUI

Target command:

```text
/btw <teaching prompt>
```

Claude Code docs and SDK behavior expose slash commands only when the host/runtime lists them as available. Learning Sidecar should not assume it can force a slash command. If direct dispatch is unavailable, emit `/btw ...` for paste/use.

## Auto-Open Strategy

1. Detect host: `codex`, `orca`, `claude`, or `generic`.
2. Build teaching prompt from topic, learner profile, and watched planning files.
3. If command bridge exists, dispatch side command.
4. Otherwise print the side command.
5. Log what was taught.
6. After user feedback, update profile depth and cycle notes.

## Open Questions

- Exact desktop automation hooks differ by app version.
- TUI slash command dispatch may be interactive-only.
- Manager integration should pass a host capability flag such as `LEARNING_SIDECAR_CAN_DISPATCH=1` only after proving dispatch works.
