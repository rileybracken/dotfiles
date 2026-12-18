---
name: decisions
description: "Record a decision or assumption where it will be followed: in Me (how the user works, on every machine) or as an opinion in a workstream's OPINIONS.md. Use when the user corrects you, states a preference or a rule for next time (\"from now on\", \"always\", \"never\", \"I prefer\", \"remember\"), makes or changes a decision about a workstream or one of its projects (\"we decided\", \"assume\"), or asks to update their decisions. Use this, never auto-memory, for feedback and preferences."
---
# Decisions

A **record** is one decision or assumption: held for now, open to change, with a date. It goes in exactly one **level**. Auto-memory holds pointers only; feedback, preferences and decisions always come here.

| Level | Holds | Where | How |
|---|---|---|---|
| **Me** | how the user works, on every machine | `~/.claude/me/DECISIONS.md` (the private `me` repo) | branch and pull request in `me`, privacy check |
| **Workstream** | opinions: decisions and assumptions about one coordinator's workstream, held for now | that coordinator's home repo: `OPINIONS.md` at its root | branch and pull request in the home repo |

A **workstream** is the unit one coordinator covers: one or more projects (an app or codebase each) and their repos. It can split later, each part with its own home repo. A **home repo** is a workstream's coordinator repo: its `CLAUDE.md` has an `## Other repos` section that lists the workstream's code repos.

A Me record beats a workstream record. That rule lives in Me, so every session loads it.

## 1. Name the record

Write it as one positive statement: what to do or what holds, and when. Add the reason the user gave. Show it to the user.

If it repeats or contradicts a record at the same level, revise that record instead: see [Revising and retiring](#revising-and-retiring).

Done when the user agrees with the wording.

## 2. Pick the level

- **About how the user works** (how you talk to them, commit, review, report, ask): Me.
- **About a coordinator's workstream** (its projects, product, users, domain, tools, code): that workstream's home repo, even when this session runs in one of its code repos. Find the home repo whose `## Other repos` lists this repo. If you can't tell which workstream, ask.
- **Tied to no coordinator's workstream:** don't record it. Tell the user it has no home.
- **A one-way door** (hard to reverse, surprising without context, the result of a real trade-off): propose an ADR in the home repo's `docs/` instead.

Before writing a workstream record, read `~/.claude/me/DECISIONS.md`. If the new record clashes with a Me record, stop and tell the user both statements.

Done when exactly one level is chosen.

## 3. Write it

1. Update the repo with `git -C <repo> pull --ff-only`, because other machines push to it too. If it fails, stop and tell the user. Make a new branch from `main` named for the record. For Me, `<repo>` is `~/.claude/me`.
2. Add the record at the end of the level's file (`DECISIONS.md` in Me, `OPINIONS.md` in a workstream), in the [record format](#record-format). Create the file if it is missing.
3. **Privacy check, Me only.** The `me` repo syncs between work and personal machines. Read the diff and remove every company, client, coworker, workstream, project, internal host, ticket key and internal URL. Write the record in general terms. A record that cannot be general belongs to a workstream: go back to step 2.
4. Commit with a message that states the record. Push the branch and open a pull request; its body quotes the record. The user reads and merges it.

Done when the pull request is open.

## Record format

```markdown
### ME-006: Show the diff before each commit
Why: I review everything that ships.
2026-12-18
```

- **ID:** `ME-` and three digits in Me; `OP-` and three digits in a workstream. The different prefixes keep the two apart when they conflict. Take the highest ID in that file, plus one. Never reuse an ID: if the newest record was retired, find its ID in the file's `git log -p`.
- **Statement:** the positive rule from step 1.
- **Why:** one line.
- **Date:** the day the record was made or last revised.

Older records with `Evidence`, `Confidence Level` and `Status` fields convert to this format when they are next revised.

## Revising and retiring

- **Revise:** change the statement or why line, add a dated evidence bullet under it saying what changed and why, and set the date.
- **Retire** (the user drops or reverses it): delete the record. Git history keeps it; the commit message gives the reason.

## Related

For a review of a whole session, use Matt Pocock's `retro` skill, then bring each decision it finds through this skill.
