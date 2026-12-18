# Global instructions

Linked to `~/.claude/CLAUDE.md` from `~/Code/dotfiles/claude/CLAUDE.md`, so it applies to every project on every machine. Keep machine-specific details out of it; they go in the files it imports.

## Project docs

Some skills (Matt Pocock's `grill-with-docs`, `domain-modeling`, `to-spec` and `setup-matt-pocock-skills`, among others) write docs such as `GLOSSARY.md`, ADRs, specs and `docs/agents/`. Where they go depends on whether the repo is mine, on any machine:

- **Mine:** every git remote it has is under `github.com/rileybracken`, or it is a coordinator's home repo, whatever its remote. A home repo has an `## Other repos` section in its `CLAUDE.md`.
- **Not mine:** any other remote, such as an `upstream` on a fork, an open source project, or a work or other organization.
- **No remote:** this machine's type decides:

@~/.claude/machine.md

Then:

- **A repo that is mine:** docs live in the repo itself. Running `/setup-matt-pocock-skills` there is fine.
- **A repo that isn't mine:** never create or edit `docs/agents/`, `GLOSSARY.md`, ADRs or an `## Agent skills` section, and never run `/setup-matt-pocock-skills`. Other developers would see those changes. Docs go in the home repo whose `## Other repos` section lists this repo. If that is unclear, ask me once.
- **When in doubt** (no machine type above, or a remote you can't place), treat the repo as not mine.
- **Notes that span several repos** go in the `docs/` folder of their workstream's home repo.

## Issue tracker

A repo's own `docs/agents/issue-tracker.md` overrides this. So does a workstream's Tracker lens slot (in its home repo's `CLAUDE.md`) when it names a different tool, for that workstream's work. The slot also names the workstream's project or board. Otherwise use this machine's tracker:

@~/.claude/issue-tracker.md

## Me

My decisions about how I work, from my private `me` repo, which `rake install` links to `~/.claude/me`:

@~/.claude/me/CLAUDE.md

If you are in a home repo (its `CLAUDE.md` has `## Other repos`) that does not import `@~/.claude/me/playbook/coordinator.md`, say so and offer the `new-workstream` skill's fix.

Auto-memory holds pointers only, such as where a list lives. Feedback, preferences and decisions go through the `decisions` skill into Me or the workstream's `DECISIONS.md`, never into memory.
