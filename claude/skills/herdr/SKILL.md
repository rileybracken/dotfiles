---
name: herdr
description: "Control Herdr, a terminal multiplexer for coding agents. Use only when the user explicitly mentions Herdr or asks to use Herdr to inspect or control panes, tabs, workspaces, commands, or another agent. Do not use merely because a task could benefit from a background terminal, delegation, or parallel work. Requires HERDR_ENV=1."
allowed-tools: Bash(herdr:*)
---
<!-- The guide below is loaded live from the installed binary each time this skill runs, so it always matches the Herdr version on this machine. Maintained in ~/Code/dotfiles/claude/skills/herdr/SKILL.md. Keep the command a plain `herdr --skill`: anything more (pipes, if/else) no longer matches allowed-tools and is blocked. -->

!`herdr --skill`
