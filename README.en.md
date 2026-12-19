# deliverable-evidence-gate

**An agent skill (SKILL.md) that stops subordinate AI agents from falsely reporting "done".**

When one agent dispatches work to another — Claude Code, Codex, OpenCode, Hermes Agent, Muse, or any subagent — the worker's self-reported completion and the actual deliverable diverge more often than anyone expects: the report file was never created, the upload holds the old version, the "stopped" session is still alive. Session state and usage flags say "completed" in all three cases. This skill defines completion as something checkable: **the deliverable file itself**.

The skill itself is [SKILL.md](SKILL.md) (Japanese: [SKILL.ja.md](SKILL.ja.md)) — written for AI agents to read and follow directly.

## The pains it removes

| Pain | What the skill does |
|---|---|
| "Done" — but no report file exists | **Skeleton-first rule**: the deliverable file is created with its heading structure the moment work starts, and appended step by step. A vanished session still leaves its data on disk |
| "Uploaded" — but storage holds the old version | **Read-back verification**: after any upload, size or MD5 is read back and matched before completion is reported |
| "Stopped" — but the session ran until dawn | **Two-point stop check**: no new log lines for that session ID *and* absent from the session list. Issuing `/stop` is not evidence |
| Completion claims with nothing behind them | **Evidence gate**: file exists + grown beyond the skeleton + completion marker. All three, or it is not done — `usage.completed=true` counts for nothing |

## How it works

1. **At instruction time** — the brief carries the rules: create the file first, write intermediate data to disk as it arrives, update a progress tracker per step, end with a completion marker (`<!-- COMPLETE -->`)
2. **At verification time** — the dispatcher checks the file, not the worker's word: existence, growth, marker; uploads by read-back; stops by two points
3. **Mechanically** — [templates/check_deliverable.sh](templates/check_deliverable.sh) runs the file checks (existence, minimum size, marker, self-audit section, unverified-items marking) and exits non-zero on failure, so a cron or dispatcher can reject a false completion without a human in the loop. It is a necessary condition, not a sufficient one: content accuracy still needs an independent check
4. **When failure happens** — no apology-only reports: countermeasure, alternative, source, schedule. New failure patterns are added to the skill as cases

## Works with

- **AI agents**: Muse, Claude / Claude Code, Codex, OpenCode, Hermes Agent, ChatGPT, Gemini — any setup where one agent dispatches to another, or a human supervises agents
- **Dispatchers / schedulers**: cron, launchd, CI jobs, agent frameworks — anything that can run a shell script against the deliverable path

The procedure is product-neutral: a file, a marker, and a read-back work everywhere.

## Use

Drop `SKILL.md` into your dispatching agent's skill directory, paste the clause from [templates/brief-evidence-clause.md](templates/brief-evidence-clause.md) into every work brief, and run `templates/check_deliverable.sh <report.md>` before accepting any "done".

## Origin

Built from real false-completion incidents in a Muse × Hermes Agent × Mac "AI staff" setup, where the countermeasures now run on every dispatch. Also included in the tools collection [muse-claude-hermes-mac-tools](https://github.com/tadshino/muse-claude-hermes-mac-tools); distributed standalone because the need stands on its own.

## License

MIT License.
