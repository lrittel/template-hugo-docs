---
title: Architecture decision records
linkTitle: Decisions
weight: 40
description: Decisions made for this project, and why.
---

Each record captures one decision, its context, and the alternatives that were rejected.

Records have IDs in the form `ADRnnnn`, numbered in order, and are never deleted. A decision that changes is superseded by a new record. Each record sits in the folder for its status: `proposed/`, `accepted/`, `superseded/`, or `rejected/`.

## Writing a record

Write an ADR when a choice is hard to reverse or cuts across the project. Small choices stay in the PR or ticket.

The filename is the ID plus a slug, `ADRnnnn-title.md`. Template:

```markdown
---
title: "ADRnnnn: <Title>"
id: ADRnnnn
url: /project/decisions/adrnnnn/
description: <One line.>
---

Status: Proposed | Accepted | Superseded by {{</* adr "ADRnnnn" */>}} | Rejected
Date: YYYY-MM-DD
Issue: <Link to the issue, if any.>

## Context

## Decision

## Consequences

## Alternatives considered

<Options that were rejected, and why. This stops them coming back unnoticed.>
```

## Changing the status

Statuses move from Proposed to Accepted once settled. A later ADR that replaces one marks it Superseded and links forward. A rejected option becomes an ADR with status Rejected, so it is not proposed again by accident.

When an ADR changes status, change its Status line and move the file to the matching folder with `git mv`. Its URL is set from the ID, so links to it keep working.

An ADR is final once it reaches `main`. Until then it can be changed or dropped on the branch that carries it.

## Links

Link to an ADR with the `adr` shortcode, passing its ID: `{{</* adr "ADRnnnn" */>}}`. The build fails if no page has that ID. Never link to a file path.
