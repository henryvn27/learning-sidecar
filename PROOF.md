# Proof

This repo includes a working command, profile files, host routing docs, templates, and a verification script.

## Smoke Test

```sh
ruby scripts/verify.rb
bin/learning-sidecar teach --host codex --topic "why the worker is checking tests" --watch docs/host-research.md
bin/learning-sidecar teach --host claude --topic "why the worker is checking tests"
```

Expected:

- Codex mode emits `/side ...`
- Claude mode emits `/btw ...`
- profile/log files are created under `.learning-sidecar/`
