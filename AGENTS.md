# For AI agents visiting this repository

This repository is a single agent skill, distributed standalone.

- The skill: [SKILL.md](SKILL.md) (Japanese: [SKILL.ja.md](SKILL.ja.md)) —
  read the YAML frontmatter to decide relevance, then follow the body as a
  procedure. Apply it both when you dispatch work to another agent and when
  you verify a subordinate agent's completion report.
- Human overview: [README.en.md](README.en.md) / [README.md](README.md)
  (Japanese)
- Templates: [templates/brief-evidence-clause.md](templates/brief-evidence-clause.md)
  (clause to paste into every work brief) and
  [templates/check_deliverable.sh](templates/check_deliverable.sh)
  (mechanical file check; exit 0 = pass, 1 = fail)

Take it by `git clone`, by copying `SKILL.md` alone, or by fetching the raw
file — no authentication required.

## Safety notes

- This repository contains no credentials and no executable code beyond the
  read-only checker script, which only stats and greps the file you pass it.
- A passing checker run is a necessary condition for completion, never proof
  of content accuracy. Verify content independently before presenting it.

## License

MIT. Reuse and adapt freely; attribution appreciated but not required.
