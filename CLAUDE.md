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

The dotfiles are designed to be installed via a Rake task that creates symlinks from the repository files to the appropriate locations in the user's home directory. Only the files listed in `DOTFILES` at the top of the `Rakefile` are linked; it maps each repo path to its home-relative target (e.g. `zshrc` => `.zshrc`, `herdr/config.toml` => `.config/herdr/config.toml`). Add new dotfiles there. For tools that keep runtime state next to their config (Herdr, Claude), link only the config file, never the folder. Claude Code skills live in `claude/skills/<name>/SKILL.md` and are linked file by file to `~/.claude/skills/<name>/SKILL.md`. The `herdr` skill pulls `herdr --skill` in live with `` !`command` ``, so never paste a copy of Herdr's guide into it. `claude/CLAUDE.md` is linked to `~/.claude/CLAUDE.md`, the global instructions for every machine. Machine-specific choices are links made by `rake install` from `MACHINE_CHOICES` in the `Rakefile`: `~/.claude/machine.md` points to `claude/machines/work.md` or `personal.md` (a repo is the user's own when all its remotes are under their GitHub account; the machine type only decides repos with no remote), and `~/.claude/issue-tracker.md` points to one file in `claude/issue-trackers`. Never add work or company details to tracked files. Matt Pocock's skills are a Claude Code plugin installed with `--scope user` from `CLAUDE_PLUGINS` in the `Rakefile`, never vendored. `~/.claude/settings.json` is deliberately not tracked: `herdr integration install claude` writes a machine-specific absolute path into it, so it is set up per machine instead. `rake clean` removes stale links into the repo.

## Key Commands

### Installation

1. Clone the repository:
```bash
mkdir ~/Code
cd ~/Code
git clone git@github.com:rileybracken/dotfiles.git
```

2. Install dotfiles:
```bash
cd ~/Code/dotfiles
rake install
```

3. Install Vim plugins:
```
vim
:BundleInstall
```

### Vim Commands

- `,h` - Clear search highlighting
- `,e` - Open file explorer
- `,p` - Paste from clipboard with proper formatting
- `,w` - Switch windows
- `,ra` - Start a global find and replace
- `,tn` - Run test nearest to cursor
- `,tc` - Run test file
- `,ta` - Run test suite
- `,tl` - Run last test
- `,tv` - Visit test file

### Tmux Commands

- `Ctrl+a` is the prefix (instead of default `Ctrl+b`)
- `Ctrl+a r` - Reload tmux configuration
- `Ctrl+a H/J/K/L` - Resize panes

### Herdr Commands

- `Ctrl+a` is the prefix (same as tmux)
- `Ctrl+a v` or `Ctrl+a %` - Split side by side; `Ctrl+a -` - Split top and bottom
- `Ctrl+a h/j/k/l` - Move focus; `Ctrl+a H/J/K/L` - Swap panes
- `Ctrl+a q` - Detach; `Ctrl+a ?` - Show all bindings
- `herdr server reload-config` - Apply changes to `herdr/config.toml`
- `herdr --default-config` - Print every setting and its default

## Configuration Details

### Vim Configuration

- Uses Vundle for plugin management
- Configured for JavaScript/TypeScript development
- Uses ALE for linting with various fixers (prettier, autopep8)
- Includes multiple color schemes (onedark, night-owl, iceberg, oceanic-next)
- Custom key mappings for improved productivity

### Zsh Configuration

- Uses Oh My Zsh with the robbyrussell theme
- Git plugin enabled
- NVM (Node Version Manager) integration with automatic version switching
- Useful aliases for development

### Git Configuration

- Uses main as default branch
- Includes useful aliases and color settings
- Configured with global gitignore file (`~/.gitignore_global`)
- Name and email live in the untracked `~/.gitconfig.local` (created by `rake install`), included from `gitconfig`; never put personal or work identity in the tracked file

### Tmux Configuration 

- Vi mode keys
- 256 color terminal support
- Custom key bindings for pane management

## Development Workflow

This repository is mainly for setting up development environments. Updates typically involve:

1. Making changes to configuration files
2. Testing changes in your local environment
3. Committing and pushing changes to the repository
4. Using `rake install` to update symlinks if needed

When modifying these dotfiles, maintain the existing style and structure to ensure consistency.