# CLAUDE.md

Guidance for Claude Code when working on the architecture decision records
(ADRs) in this folder. The rules in `docs/CLAUDE.md` also apply.

- `_index.md` holds the template, the numbering, when to write an ADR, and how
  to change a status. Read it before you add or change an ADR.
- A folder is a status. Change the `Status:` line and move the file with
  `git mv` in the same commit.
- Every ADR needs `id`, `url`, and a one-line `description` in its front
  matter. The URL comes from the ID, so links survive a move.
- Link to an ADR with `{{< adr "ADRnnnn" >}}`, never to a file path.
