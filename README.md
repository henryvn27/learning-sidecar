# Learning Sidecar

Learning Sidecar teaches the user what the worker is doing without derailing the main work. It opens a side conversation when the host supports it, otherwise it prints the exact side prompt to paste.

Parent manager: https://github.com/henryvn27/orca-framework

## What It Does

1. Teaches the worker's current action in plain language.
2. Opens that teaching in the host's side channel when possible:
   - Codex / manager desktop: `/side <prompt>` when available.
   - Codex CLI/TUI: `/side <prompt>` where slash commands are available.
   - Claude Code desktop/TUI: `/btw <prompt>`.
3. Tracks local learner state so explanations improve over time.
4. Reviews each cycle for what landed well and what did not.

## Local Files

By default it reads and writes:

- `.learning-sidecar/learner-profile.md`
- `.learning-sidecar/teaching-log.md`
- `.learning-sidecar/cycle-notes.md`
- tracked planning files passed with `--watch`, such as `docs/plan.md` or `.orca/runs/*-plan.md`

## Quick Use

```sh
bin/learning-sidecar teach --host codex --topic "why the worker is editing the catalog" --watch docs/plan.md
```

Output is either:

- a host command, such as `/side ...` or `/btw ...`
- or a fallback teaching prompt to paste into the side channel

## Verify

```sh
ruby scripts/verify.rb
```

## Research

See [docs/host-research.md](docs/host-research.md).

## Proof

See [PROOF.md](PROOF.md).

## Progress HTML

This repo has a root [progress.html](progress.html) status surface.

Agent rule: if `progress.html` exists, update it after meaningful lifecycle changes and before final response. Keep the current goal, Do next, progress bar, latest update, slice/chunk states, timestamps, next actions, and verification evidence current. Do not install hooks, watchers, daemons, or wrappers.
