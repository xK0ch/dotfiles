# dotfiles

My personal config files. Clone this repo and run `install.sh` to bring a new machine into my preferred state.

## Structure

```
install.sh                  Entry point, asks which components to install
claude/
├── CLAUDE.md               Claude Code preferences, goes to ~/.claude/CLAUDE.md
├── settings.json           Claude Code settings, goes to ~/.claude/settings.json
└── skills/                 Own Claude Code skills, go to ~/.claude/skills/
arch/
├── setup.sh                Arch Linux packages, services and system settings
└── config/MangoHud/        MangoHud overlay config, goes to ~/.config/MangoHud/
```

`claude/settings.json` turns off the Claude attribution in commits and PRs and enables the third-party plugins below.

## Configuration

### Third-party Claude Code plugins

Skills by other authors are not in this repo. `claude/settings.json` declares them as plugin marketplaces:

| Plugin      | Source                                                                | Call it with                                                   |
| ----------- | --------------------------------------------------------------------- | -------------------------------------------------------------- |
| `ponytail`  | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `/ponytail-review`, `/ponytail-audit` and more, see its README |
| `hallmark`  | [nutlope/hallmark](https://github.com/nutlope/hallmark)               | `/hallmark:hallmark`                                           |
| `humanizer` | [blader/humanizer](https://github.com/blader/humanizer)               | `/humanizer:humanizer`, English texts only                     |

- Claude Code clones each marketplace and installs the plugin in the first session after `install.sh`.
- `"autoUpdate": true` makes Claude Code check for new versions in the background after the first message of a session. Third-party marketplaces have auto-update off by default.
- If an update arrives, run `/reload-plugins` or restart Claude Code.
- `ponytail` runs JavaScript hooks after every turn. Auto-update installs new versions of that code without review. To pin a version, add `"ref": "<tag>"` to its `source`.

To add a plugin:

1. Add the repo to `extraKnownMarketplaces` in `claude/settings.json`.
2. Add `"<plugin>@<marketplace>": true` to `enabledPlugins`.
3. Run `./install.sh`, then commit.

If you enable or disable plugins in the `/plugin` menu, the next `install.sh` overwrites that change. Always edit `claude/settings.json` in this repo.

### Change a config

1. Edit the file in this repo, for example `claude/CLAUDE.md`.
2. Run `./install.sh` to copy it to its live location.
3. Commit and push.

### Add a dotfile

1. Put the file into a subfolder, for example `vim/.vimrc`.
2. Add an `install_file` line to the matching component function in `install.sh`, for example `install_claude`. For a new component, add a function and an entry in the selection menu.
3. Run `./install.sh` to test it, then commit.

A new Claude Code skill needs no change in `install.sh`. Put its folder into `claude/skills/`, for example `claude/skills/<name>/SKILL.md`.

## Run locally

| Command                                                  | Effect                                    |
| -------------------------------------------------------- | ----------------------------------------- |
| `git clone https://github.com/xK0ch/dotfiles ~/dotfiles` | Gets the repo                             |
| `~/dotfiles/install.sh`                                  | Asks for the components and installs them |

`install.sh` offers two components:

- `claude` copies `claude/CLAUDE.md`, `claude/settings.json` and `claude/skills/` into `~/.claude/`.
- `arch` runs `arch/setup.sh`. It installs all packages, enables the services and prints the manual steps at the end. It works on Arch Linux only.

Enter numbers or names, for example `1`, `1 2` or `claude arch`, or `a` for all. You can run `install.sh` again at any time.

## Decisions

**Copy instead of symlink.** Symlinks on Windows need Developer Mode or admin rights. Copying works the same on all systems without setup. The cost: after an edit in the repo, run `install.sh` again.

**No backups for `claude`.** The repo is the only source, so `install.sh` overwrites `CLAUDE.md` and `settings.json`. It deletes `~/.claude/skills/` and copies it again, so a skill that is not in this repo disappears. To keep a skill, put it into `claude/skills/` first. Everything else in `~/.claude/` stays, for example the login, session history, memory, plugin cache and `settings.local.json`.
