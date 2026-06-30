# Learner Model

Learning Sidecar uses local markdown files instead of a database.

## Files

- `.learning-sidecar/learner-profile.md`: stable known/unknown topics and teaching preferences.
- `.learning-sidecar/teaching-log.md`: what was taught each cycle.
- `.learning-sidecar/cycle-notes.md`: feedback about what worked or missed.

## Rules

- Do not over-explain topics listed under `Avoid Re-explaining`.
- Prefer one concrete explanation tied to the worker's current action.
- Ask for level feedback: too basic, right, too technical.
- Update explanation depth only from evidence, not guesswork.
- Keep local profile files project-specific unless the user asks for global memory.
