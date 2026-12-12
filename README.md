# Riley Bracken's dot files

These are config files to set up a system the way I like it.

* [Pre-Install](#pre-install)
* [Set up GitHub](#set-up-github)
* [Installation](#installation)
* [Post-Install](#post-install)
* [iTerm configuration](#iterm-configuration)
  * [Loading settings and data](#loading-settings-and-data)
  * [Updating the export](#updating-the-export)
* [Herdr](#herdr)
  * [Key bindings](#key-bindings)
  * [Changing the config](#changing-the-config)

Follow the steps in order. The installers in Pre-Install write
to `~/.zshrc`, so run them all before `rake install` links
`~/.zshrc` to this repo. If an installer runs afterwards, it
edits the repo's `zshrc` instead and leaves an uncommitted change.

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

Install [Herdr](https://herdr.dev), a terminal workspace manager
for AI coding agents (see [Herdr](#herdr) below):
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

## Herdr
[Herdr](https://herdr.dev) is a terminal workspace manager for
AI coding agents. Like tmux, a background server keeps panes
running after you detach, and it shows each agent's state
(working, blocked, done) in a sidebar. It is not tmux, so
`tmux.conf` doesn't apply to it.

The config is `herdr/config.toml`. `rake install` links it to
`~/.config/herdr/config.toml`, which is the only place Herdr
reads it from. Only the file is linked, not the folder, because
`~/.config/herdr` also holds Herdr's sockets, logs and sessions.

To link it by hand instead:
```
$ mkdir -p ~/.config/herdr
$ ln -sf ~/Code/dotfiles/herdr/config.toml ~/.config/herdr/config.toml
```

To restore Claude Code sessions in Herdr panes, install the
Claude integration once on each machine:
```
$ herdr integration install claude
$ herdr integration status
```

Changes from the defaults:
* `prefix = "ctrl+a"`, the same prefix as tmux.
* `prefix+%` also splits side by side, like tmux.
* `onboarding = false` was written by Herdr itself when
  first-run setup finished.

Notifications use the default and show inside Herdr.

### Key bindings
All of these start with the prefix, `ctrl+a`.

| Keys | Action |
| --- | --- |
| `c` | New tab |
| `Shift+T` | Rename tab |
| `Shift+X` | Close tab |
| `v` or `%` | Split side by side |
| `-` | Split top and bottom |
| `x` | Close pane |
| `z` | Zoom pane |
| `h` `j` `k` `l` | Move focus |
| `Shift+H` `J` `K` `L` | Swap panes |
| `r` | Resize mode (`h`/`l` to resize) |
| `Shift+D` | Close workspace |
| `q` | Detach |
| `?` | Show all bindings |

There is no way to send `ctrl+a` itself to the pane, so vim's
`ctrl+a` (increment a number) doesn't work inside Herdr. The
same is already true in tmux, where `tmux.conf` uses `ctrl+a ctrl+a`
to cycle panes.

### Changing the config
Edit `herdr/config.toml`, then apply it to the running server:
```
$ herdr server reload-config
```

See every setting and its default with `herdr --default-config`.

Herdr also writes to `config.toml` itself, for example from its
settings screen. If that replaces the link with a regular file,
copy any changes you want to keep into `herdr/config.toml`, then
run `rake install` again (it backs up the regular file and puts
the link back).
