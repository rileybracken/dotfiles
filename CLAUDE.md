# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Structure

This repository contains dotfiles for setting up a developer environment on macOS with:
- Zsh (with Oh My Zsh)
- Vim (with Vundle plugin manager)
- Tmux
- Herdr (terminal workspace manager for AI coding agents)
- Git
- iTerm2 configuration

The dotfiles are designed to be installed via a Rake task that creates symlinks from the repository files to the appropriate locations in the user's home directory. Only the files listed in `DOTFILES` at the top of the `Rakefile` are linked; it maps each repo path to its home-relative target (e.g. `zshrc` => `.zshrc`, `herdr/config.toml` => `.config/herdr/config.toml`). Add new dotfiles there. For tools that keep runtime state next to their config (Herdr, Claude), link only the config file, never the tool's folder. A folder we own entirely, with no runtime state in it, may be linked whole: `~/.claude/me` is. Claude Code skills live in `claude/skills/<name>/SKILL.md` and are linked file by file to `~/.claude/skills/<name>/SKILL.md`. The `herdr` skill pulls `herdr --skill` in live with `` !`command` ``, so never paste a copy of Herdr's guide into it. `claude/CLAUDE.md` is linked to `~/.claude/CLAUDE.md`; it is a one-line pointer to `~/.claude/me/CLAUDE.md`, where the global instructions live. Never add work or company details to tracked files. Git name and email live in the untracked `~/.gitconfig.local` (created by `rake install`), included from `gitconfig`; never put personal or work identity in the tracked file. Matt Pocock's skills are a Claude Code plugin installed with `--scope user` from `CLAUDE_PLUGINS` in the `Rakefile`, never vendored. `~/.claude/settings.json` is deliberately not tracked: `herdr integration install claude` writes a machine-specific absolute path into it, so it is set up per machine instead. The user's global instructions, their opinions about how they work (`ME-###` records) and the coordinator playbook live in the private `me` repo, never here: `set_up_me` clones it to `ME_REPO` and links the whole folder to `~/.claude/me`, or to the stub in `claude/me-missing` until it is cloned, and `claude/CLAUDE.md` imports `~/.claude/me/CLAUDE.md`. `link_me_skills` links each `me/skills/<name>/SKILL.md` file by file through `~/.claude/me`; `claude/me-missing` mirrors any `me` file something imports, so a missing import fails loudly. Refer to it only through `~/.claude/me`. The `opinions` skill lives in `me` too and records new ones there or in a workstream's `OPINIONS.md`. `rake clean` removes stale links into the repo, including a renamed skill's old link.
