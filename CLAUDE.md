# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Structure

This repository contains dotfiles for setting up a developer environment on macOS with:
- Zsh (with Oh My Zsh)
- Vim (with Vundle plugin manager)
- Tmux
- Git
- iTerm2 configuration

The dotfiles are designed to be installed via a Rake task that creates symlinks from the repository files to the appropriate locations in the user's home directory. Only the files listed in `DOTFILES` at the top of the `Rakefile` are linked (as `~/.<name>`); add new dotfiles there. `rake clean` removes stale links into the repo.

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