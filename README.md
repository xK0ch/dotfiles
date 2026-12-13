# dotfiles

My personal config files, version-controlled. Clone this repo and run `install.sh` to get a new machine into my preferred state.

## What's in here

| Path in repo | Purpose |
|---|---|
| `claude/CLAUDE.md` | Claude Code preferences, installed to `~/.claude/CLAUDE.md` |
| `claude/settings.json` | Claude Code settings (no Claude attribution in commits and PRs, third-party plugins `ponytail`, `hallmark` and `humanizer`), installed to `~/.claude/settings.json` |
| `claude/.ponytail-band` | Hides the ponytail band above the Claude Code prompt, installed to `~/.claude/.ponytail-band` |
| `claude/skills/readme/SKILL.md` | Claude Code skill that gives every README the same fixed structure and language rules. Installed to `~/.claude/skills/readme/SKILL.md`, call it with `/readme` |
| `arch/setup.sh` | Arch Linux package installation and system setup |
| `arch/config/MangoHud/MangoHud.conf` | MangoHud overlay config, installed to `~/.config/MangoHud/` |

## Install on a new machine

```bash
git clone https://github.com/xK0ch/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` is always the entry point:

- Prompts which components to install. Pick one or several:
  - `claude` deploys the Claude Code config (`claude/CLAUDE.md`, `claude/settings.json`, `claude/.ponytail-band`, `claude/skills/`).
  - `arch` runs `arch/setup.sh`, which installs all packages and enables services (Arch Linux only).
- Enter numbers or names (e.g. `1`, `2`, `1 2`, `claude arch`), or `a` for all.
- Idempotent, safe to re-run anytime.

### What `claude` replaces

The `claude` component gives a clean start. The repo is the only source, so it makes no backups.

- `~/.claude/CLAUDE.md`, `~/.claude/settings.json` and `~/.claude/.ponytail-band` are overwritten.
- `~/.claude/skills/` is deleted and copied again from `claude/skills/`. A skill that is not in this repo is removed.
- Everything else in `~/.claude/` stays: login, session history, memory, plugin cache, `settings.local.json`.

If you want to keep a skill, put it into `claude/skills/` before you run `install.sh`.

## Updating a config

1. Edit the file in this repo (e.g. `claude/CLAUDE.md`).
2. Run `./install.sh` to copy it to its live location.
3. Commit and push.

## Adding a new dotfile

1. Drop the file into a subfolder (e.g. `vim/.vimrc`).
2. Add an `install_file` line inside the matching component function in `install.sh` (e.g. `install_claude`), or add a new component function plus an entry in the selection menu.
3. Run `./install.sh` to test, then commit.

A new Claude Code skill needs no change in `install.sh`. Put its folder into `claude/skills/`, for example `claude/skills/<name>/SKILL.md`.

## Third-party Claude Code plugins

Skills by other authors are not copied into this repo. `claude/settings.json` declares them as plugin marketplaces instead:

| Plugin | Source | Call it with |
|---|---|---|
| `ponytail` | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `/ponytail-review`, `/ponytail-audit` and more, see its README |
| `hallmark` | [nutlope/hallmark](https://github.com/nutlope/hallmark) | `/hallmark:hallmark` |
| `humanizer` | [blader/humanizer](https://github.com/blader/humanizer) | `/humanizer:humanizer`, English texts only |

- Claude Code clones each marketplace and installs the plugin in the first session after `install.sh`.
- `"autoUpdate": true` makes Claude Code check for new versions in the background after the first message of a session. Third-party marketplaces have auto-update off by default.
- If an update arrives, run `/reload-plugins` or restart Claude Code.
- `ponytail` runs JavaScript hooks after every turn. Auto-update installs new versions of that code without review. To pin a version, add `"ref": "<tag>"` to its `source`.
- `claude/.ponytail-band` contains `off`. With it, `ponytail` hides its band above the prompt in every session. `/ponytail band on` shows the band again until the next `install.sh` run.
- The file is an internal detail of `ponytail`, not a documented setting. If an update moves it, the band shows again.

To add another plugin:

1. Add the repo to `extraKnownMarketplaces` in `claude/settings.json`.
2. Add `"<plugin>@<marketplace>": true` to `enabledPlugins`.
3. Run `./install.sh`, then commit.

If you enable or disable plugins in the `/plugin` menu, the next `install.sh` overwrites that change. Always edit `claude/settings.json` in this repo.

## Why copy instead of symlink?

Symlinks would let you edit the live file and have changes show up in the repo automatically, but on Windows they require Developer Mode or admin privileges. Copying works the same on all three OSes with zero setup. The downside: after editing in the repo you have to re-run `install.sh`.
