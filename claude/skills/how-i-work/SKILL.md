---
name: how-i-work
description: "Feedback on how you work: record it in the right layer so it sticks. Use when the user corrects you, states a preference or a rule for next time (\"from now on\", \"always\", \"never\", \"I prefer\", \"remember\"), or asks to update how-I-work or how-we-work. Asks whether it is personal or the team's before writing anything."
---
# How I work

Feedback is a **lesson**. Each lesson belongs in exactly one **layer**. Personal layers are the user's, so you write them. Team layers belong to the team, so you only propose changes and the team decides. This keeps the user's habits off other developers and leaves room for team and individual autonomy.

| Layer | Holds | Where | How |
|---|---|---|---|
| **I, everywhere** | the user's own way of working, on every machine | `~/Code/dotfiles` (see step 3) | branch, pull request |
| **I, this repo** | the user's own way of working in one repo | `CLAUDE.local.md` at the repo root | edit |
| **We, this repo** | the team's way of working in one repo | the repo's `CLAUDE.md`, `AGENTS.md` or `.claude/` | propose |
| **We, the team or org** | shared across a team's repos, e.g. a whole platform area or company | the team's **home repo** or shared plugin | propose |

## 1. Name the lesson

Write the lesson as one positive rule: what to do, and in which situation. Add the reason when the user gave one. Show it to the user.

Done when the user agrees with the wording.

## 2. Pick the layer

Ask, unless the user already said:

1. "Is this your preference, or the team's?"
2. For a personal lesson: "Everywhere, or only in this repo?"
3. For a team lesson: "This repo only, or the whole team or area?"

Done when exactly one row of the table is chosen.

## 3. Write it

### I, everywhere

1. Update `main` with `git -C ~/Code/dotfiles pull --ff-only`, because other machines push here too. If it fails, stop and tell the user. Then make a new branch from `main` named for the lesson.
2. Put the lesson where it is read:
   - About a tool or task that has a skill in `claude/skills/`: edit that skill.
   - Anything else: the `## How I work` section of `claude/CLAUDE.md`. Keep each lesson to one bullet; this file loads in every session.
   - A new file that must reach the home directory: add it to `DOTFILES` in the `Rakefile`, and tell the user to run `rake install` on their other machines.
3. **Privacy check.** The dotfiles repo is pushed to GitHub. Read the diff and remove every company, client, coworker, internal host, project key, custom field id and internal URL. Write the lesson in general terms. A lesson that cannot be general is not "I, everywhere": go back to step 2.
4. Commit on the branch with a message that states the lesson. Push the branch and open a pull request with `gh pr create`; its body quotes the lesson and names every file changed. The user reads and merges it; other machines get the lesson after the merge.

### I, this repo

Add the lesson to `CLAUDE.local.md` at the repo root. Create it if missing. Git ignores it, so it stays on this machine and this checkout.

### We, this repo

Apply the global rules in `~/.claude/CLAUDE.md` for whether the repo is the user's own.

- **The user's own repo:** edit the file on a new branch, then open a pull request as in "I, everywhere".
- **Any other repo:** draft the change and show it. Ask before you make a branch, commit, push or open a merge request.

### We, the team or org

Find the team's home repo or shared plugin: look for a pointer in the repo's `CLAUDE.md` or `AGENTS.md`, else ask the user. Draft the change against it and show it. Ask before you make a branch or open a merge request. If the user does not own it, offer to write the proposal as a merge request or a message to its owners.

Done when the lesson is in its layer, or a proposal is in front of the user.

## Related

For a review of a whole session (navigation, checks, standards, steering files), use Matt Pocock's `retro` skill, then bring each lesson it finds through this skill.
