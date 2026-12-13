---
name: agent-team
description: "Run and moderate a team of coding agents in Herdr panes: start several agents side by side, give each a task, have them review each other's work, and merge the results. Use when the user asks for multiple agents in Herdr to work on, discuss, or cross-check something together. Prefer subagents or the org's review agents unless the user wants to watch or steer agents live, or wants agents from other vendors. Load the herdr skill too for command syntax."
---
# Running an agent team in Herdr

You are the moderator. The agents never talk to each other directly: you hand each one its task, collect its answer from a file, make the decisions, and send the next round. Load the `herdr` skill for exact command syntax, and check `test "${HERDR_ENV:-}" = 1` before doing anything.

## 1. Make a run folder inside the project

```bash
RUN="$(git rev-parse --show-toplevel 2>/dev/null || pwd)/.agent-team/<short-run-name>"
mkdir -p "$RUN"
```

- `.agent-team/` is ignored by the global gitignore, so it never shows up in `git status`.
- Keep it inside the agents' working directory. Do not use `/tmp` or `--add-dir`: a new Claude asks whether to trust an added folder, and Herdr does not recognize that dialog as blocked, so prompts stall silently.
- Always give agents the absolute `$RUN` path. If agents run in separate worktrees, they still share this one folder in the main checkout.

## 2. Lay out the panes

Check `herdr pane layout --pane "$HERDR_PANE_ID"`. In a wide pane, split once to the right, then split that new pane down for each extra agent, so the user keeps a full-height column:

```bash
A=$(herdr pane split --current --direction right --cwd "$PWD" --no-focus | jq -r .result.pane.pane_id)
B=$(herdr pane split --pane "$A" --direction down --cwd "$PWD" --no-focus | jq -r .result.pane.pane_id)
```

## 3. Start the agents

Give each a short unique name (`[a-z][a-z0-9_-]*`) and start them in parallel:

```bash
herdr agent start writer-1 --kind claude --pane "$A" --timeout 60000 -- --permission-mode acceptEdits &
wait
```

`acceptEdits` approves file edits in the project but still stops for shell commands. In auto mode you are not allowed to approve another agent's permission prompts, so an agent that runs `wc` or `awk` stalls until the user steps in. Prevent this in every prompt: tell agents to use only their Read, Write and Edit tools and run no shell commands. Count words or run checks yourself.

## 4. Talk through files, not screens

Every prompt names the exact file the agent must write its answer to, for example `$RUN/review-writer-1.md`. Read those files to get the answers. Use `herdr agent read` only to diagnose a stuck agent.

- Each agent writes only its own files. You do any merging, so two agents never edit the same file.
- Send prompts in parallel and wait on all of them:

```bash
herdr agent prompt writer-1 "… Write your answer to $RUN/answer-writer-1.md. Use only Read, Write and Edit; run no shell commands." --wait --timeout 240000 \
  | jq -c '{a:"writer-1", s:(.result.agent.agent_status // .error.code)}' &
wait
```

## 5. Moderate in rounds

1. **Work:** each agent produces its piece.
2. **Report:** each agent reads everyone's files and writes findings (overlaps, errors, gaps), changing nothing yet.
3. **Decide:** you settle every conflict and write the decisions, including who owns what, to a file such as `$RUN/plan.md`. Send each agent only the changes that concern it.
4. **Revise**, then **cross-check:** every agent reviews the whole result, not just its own part.
5. **Sign off:** each writes `AGREE` / `CLEAN`, or one specific objection, to its own file. Repeat until all agree.

When agents' proposals differ, go with the majority, say so in the next prompt, and still ask everyone to sign off.

## 6. When Herdr's state looks wrong

- `agent_blocked` or `blocked`, but the screen shows an idle prompt: Herdr misread the state. Read the pane; if it is idle, retry the prompt once. Greyed-out text in Claude's input box is only a suggestion, not real input.
- `agent_prompt_stalled`: read the pane. If a dialog is showing, do not answer it yourself unless it only concerns the run folder you created; otherwise tell the user which pane needs them. If your prompt text is sitting unsent in the input box, send `Enter` with `herdr agent send-keys`.
- A real permission prompt: leave it, finish what you can, and tell the user which pane (`w1:pN`) is waiting and what it asks.

## 7. Clean up

- Move deliverables the user wants to keep out of `$RUN` (or tell them where they are).
- Close the agent panes with `herdr pane close <pane_id>` when the user is done with them; closing a pane ends its agent.
- Delete `$RUN` unless the user wants to keep the transcript of the run.
