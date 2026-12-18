# Riley Bracken's dot files

These are config files to set up a system the way I like it.

* [Quick start](#quick-start)
* [Pre-Install](#pre-install)
* [Set up GitHub](#set-up-github)
* [Installation](#installation)
* [Post-Install](#post-install)
* [iTerm configuration](#iterm-configuration)
  * [Loading settings and data](#loading-settings-and-data)
  * [Updating the export](#updating-the-export)

Follow the steps in order. The installers in Pre-Install write
to `~/.zshrc`, so run them all before `rake install` links
`~/.zshrc` to this repo. If an installer runs afterwards, it
edits the repo's `zshrc` instead and leaves an uncommitted change.

## Quick start
The whole setup on a fresh laptop, in order. Each step is described in
full below.

1. Install Claude Code, git, the GitHub CLI and Herdr
   ([Pre-Install](#pre-install)).
2. Log in with `gh auth login` to your personal GitHub account, even on a
   work laptop, so `rake install` can clone your private `me` repo
   ([Set up GitHub](#set-up-github)).
3. Clone this repo and run `rake install` ([Installation](#installation)).
   It asks for the machine type and issue tracker, links the dotfiles,
   clones `me` and links it, and installs the Claude Code plugin.
4. Run `herdr integration install claude` ([Post-Install](#post-install)).
5. Start Claude in any folder and say "new workstream". The
   `new-workstream` skill (from `me`) creates the workstream's home repo.
6. Start the coordinator: open a Herdr session inside the home repo and
   start Claude there. Approve the playbook import on first launch.

## Pre-Install
Set up the laptop with [Thoughtbot's laptop script](https://github.com/thoughtbot/laptop).
It installs Homebrew, the Xcode command line tools (which include
git) and common development tools:
```
$ curl --remote-name https://raw.githubusercontent.com/thoughtbot/laptop/main/mac
$ sh mac 2>&1 | tee ~/laptop.log
```

Install iTerm and the GitHub CLI:
```
$ brew install --cask iterm2
$ brew install gh
```

Install [Oh My Zsh](https://ohmyz.sh). `RUNZSH=no` stops it from
starting a new shell when it finishes, and `KEEP_ZSHRC=yes` stops it
from replacing `~/.zshrc`:
```
$ RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

Install [nvm](https://github.com/nvm-sh/nvm#installing-and-updating)
using the install command from its README, which is pinned to the
current release. Put `PROFILE=/dev/null` in front of `bash` so it
doesn't edit `~/.zshrc`; this repo's `zshrc` already loads nvm:
```
$ curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/<version>/install.sh | PROFILE=/dev/null bash
```

Install [Claude Code](https://code.claude.com). It installs to
`~/.local/bin`, which this repo's `zshrc` adds to `PATH`:
```
$ curl -fsSL https://claude.ai/install.sh | bash
```

Install [Herdr](https://herdr.dev):
```
$ curl -fsSL https://herdr.dev/install.sh | sh
```

## Set up GitHub
Log in with the GitHub CLI. Choose SSH as the protocol, and let it
generate a new SSH key and add it to your GitHub account:
```
$ gh auth login
```

## Installation
Clone the repository:
```
$ mkdir -p ~/Code
$ cd ~/Code
$ git clone git@github.com:rileybracken/dotfiles.git
$ cd ~/Code/dotfiles
```

Install the dotfiles. This links each file listed in
`DOTFILES` at the top of the `Rakefile` to its place in your
home directory, for example `zshrc` to `~/.zshrc` and
`herdr/config.toml` to `~/.config/herdr/config.toml`. Existing
links are replaced, and existing files or folders are kept as
`<name>.backup-<timestamp>`.
```
$ rake install
```

The first time, it also asks for your git name and email and saves
them in `~/.gitconfig.local`. That file isn't tracked, so each
machine can use its own (for example a work email). The shared
`gitconfig` includes it.

Open a new terminal tab so the new `~/.zshrc` is loaded.

To add a new dotfile, add it to `DOTFILES` with the path it
should be linked to, and run `rake install` again.

To remove old links into this repo that are no longer in
`DOTFILES`, run:
```
$ rake clean
```

## Post-Install

Set up Vundle. Do this after `rake install`, because
`~/.vim` is a link to the repo's `vim` folder and the
plugins live in `vim/bundle` (ignored by git):
```
$ git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim
```

Install the Vundle plugins by running `:BundleInstall` in vim.

Install Herdr's Claude Code integration:
```
$ herdr integration install claude
```

`rake install` also links three Claude Code skills from `claude/skills`:
- `herdr` loads Herdr's own agent guide (`herdr --skill`) live from the
  installed binary each time it runs, so it stays current after
  `herdr update` with nothing to regenerate.
- `agent-team` is the playbook for running several agents in Herdr
  panes and moderating them. Agents share files in `.agent-team/` at
  the project root, which `gitignore_global` ignores in every repo.
- `decisions` records a decision or a preference where it will be
  followed: in Me for how you work, or in a workstream's `DECISIONS.md`.
  It was called `how-i-work`; after pulling the rename, run
  `rake install` and then `rake clean` to swap the links.

### Claude Code setup
`rake install` also sets up Claude Code for this user only. Nothing is
written into any project repo:
- Links `claude/CLAUDE.md` to `~/.claude/CLAUDE.md`, the global
  instructions for every project. It says where project docs go: in the
  repo when the repo is yours (a coordinator's home repo always is), and
  never into repos that aren't, so coworkers' repos stay untouched. Their
  docs go in the home repo that lists them.
- Offers to clone your private `me` repo (`ME_REPO` in the `Rakefile`)
  and links it, as a whole folder, to `~/.claude/me`. It holds your
  decisions about how you work and the coordinator playbook, and
  `claude/CLAUDE.md` imports `~/.claude/me/CLAUDE.md`. Until it is
  cloned, `~/.claude/me` links to the stub in `claude/me-missing`, which
  tells Claude to remind you. Everything refers to it through
  `~/.claude/me`, never the clone path. Each skill in `me/skills` is
  linked file by file to `~/.claude/skills/<name>/SKILL.md`, and
  `rake clean` removes the link when a skill leaves `me`.
- Asks two questions once per machine, and links the chosen file into
  `~/.claude/`:
  - **Work or personal?** (`claude/machines` → `~/.claude/machine.md`).
    On any machine, a repo is yours when all its remotes are under your
    GitHub account, so a personal repo cloned on a work machine still
    gets its docs. The answer only decides repos with no remote: yours on
    a personal machine; not yours on a work machine, since it's probably
    an unpushed work repo.
  - **Issue tracker?** (`claude/issue-trackers` →
    `~/.claude/issue-tracker.md`): `linear` or `none`.

  To change an answer, delete the link and run `rake install` again. To
  add an option, add a file to that folder.
- Installs [Matt Pocock's skills](https://github.com/mattpocock/skills)
  as a Claude Code plugin with `--scope user`. The plugin updates itself.

Connect Linear on machines that use it. Add Linear's MCP server, then
run `/mcp` in Claude Code to log in (check
[Linear's MCP docs](https://linear.app/docs/mcp) if the address has changed):
```
$ claude mcp add --transport http --scope user linear https://mcp.linear.app/mcp
```

In each of your own repos, run `/setup-matt-pocock-skills` once. Choose
**Other** for the issue tracker and record Linear with the team. Don't
run it in repos you don't own.

## iTerm configuration
All iTerm settings, profiles and app data are kept in
`iTerm2_settings.itermexport`, a full export made with iTerm's
"Export All Settings and Data" feature.

### Loading settings and data
1. Open iTerm and go to `Settings > General > Settings`.
2. Click `Import All Settings and Data…` and choose
   `~/Code/dotfiles/iTerm2_settings.itermexport`.
3. Quit and reopen iTerm to finish applying the settings.

Importing replaces your current iTerm settings, so export
your own first if you want to keep them.

To load only the profile (colors, font, keys) and leave the
other settings alone, import `iterm.json` instead from
`Settings > Profiles > Other Actions… (bottom left) > Import JSON Profiles…`,
then set that profile as the default.

### Updating the export
After changing iTerm settings, save a new export over the old one:

1. Go to `Settings > General > Settings`.
2. Click `Export All Settings and Data…` and save it as
   `~/Code/dotfiles/iTerm2_settings.itermexport`.
3. Commit the updated file.

The export is a compressed archive, so `git diff` can't show
what changed. Write the changes in the commit message.
