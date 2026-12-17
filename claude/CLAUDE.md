# Global instructions

Linked to `~/.claude/CLAUDE.md` from `~/Code/dotfiles/claude/CLAUDE.md`, so it applies to every project on every machine. Keep machine-specific details out of it; they go in the files it imports.

## Project docs

Some skills (Matt Pocock's `grill-with-docs`, `domain-modeling`, `to-spec` and `setup-matt-pocock-skills`, among others) write docs such as `GLOSSARY.md`, ADRs, specs and `docs/agents/`. Where they go depends on whether the repo is mine, on any machine:

- **Mine:** every git remote it has is under `github.com/rileybracken`.
- **Not mine:** any other remote, such as an `upstream` on a fork, an open source project, or a work or other organization.
- **No remote:** this machine's type decides:

@~/.claude/machine.md

Then:

- **A repo that is mine:** docs live in the repo itself. Running `/setup-matt-pocock-skills` there is fine.
- **A repo that isn't mine:** never create or edit `docs/agents/`, `GLOSSARY.md`, ADRs or an `## Agent skills` section, and never run `/setup-matt-pocock-skills`. Other developers would see those changes. Ask me where the docs should go instead.
- **When in doubt** (no machine type above, or a remote you can't place), treat the repo as not mine and ask.
- **Notes that span several projects** go in `~/Code/docs/`, one folder per topic.

## Issue tracker

A repo's own `docs/agents/issue-tracker.md` overrides this. Otherwise use this machine's tracker:

@~/.claude/issue-tracker.md

## How I work

My own lessons for every machine. Follow the `Active` ones. Record new ones with the `how-i-work` skill, which also decides whether a lesson is mine or a team's.

### HIW-001: Commit on a new branch, never on main
In every repo, push the branch and open a pull request (or merge request) for me to review, and leave merging to me.

**Evidence**:
- 2026-12-14: I asked for every change to come to me for review first. I read every Markdown and steering file that ships, so I can answer for it when someone asks.

**Confidence Level:** High
**Last Updated:** 2026-12-14
**Status:** Active

### HIW-002: One branch and pull request per session when we work together
When I work back and forth with you in a session (planning, coordinating agents, editing shared docs), commit to one branch as we go and open one pull request for the whole session when it ends. Work handed to an agent for a ticket still gets its own branch and pull request per ticket. This narrows HIW-001; it doesn't replace it.

**Evidence**:
- 2026-12-15: I said that over a coordinating session we keep committing as we go and open one pull request at the end, and that each ticket still gets its own pull request.

**Confidence Level:** High
**Last Updated:** 2026-12-15
**Status:** Active

### HIW-003: Be extremely concise when reporting to me
When reporting information to me, be extremely concise and sacrifice grammar for the sake of concision.

**Evidence**:
- 2026-12-17: I asked for this outright.

**Confidence Level:** High
**Last Updated:** 2026-12-17
**Status:** Active
