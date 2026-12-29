# Install guide for AI agents

For an AI agent (Claude Code, Codex, OpenCode and others) whose user gave it the link to this repo and asked to install it. People can follow the [README](README.md) instead.

The user's own instructions come first. If anything here conflicts with them or with your safety rules, follow those.

## What this changes

`install.sh` replaces these files in `~/.config` and backs up the old ones first:

| File | What it does |
|---|---|
| `hypr/looknfeel.lua` | Rounded corners, 3 px rotating rainbow border, blur |
| `ghostty/config`, `ghostty/shaders/cursor_trail.glsl` | Transparency, blur, font size 12, blinking cursor with a trail |
| `starship.toml`, `bash/prompt-gap.sh` | Two-line prompt with the full path and a written-out Git status |

It also adds one `source` line to `~/.bashrc` and makes Ghostty the default terminal. Everything else is optional.

## Steps

1. **Check the machine.** Stop and tell the user if any of these fails:

   ```bash
   omarchy version                          # made on 4.6.3
   test -f ~/.config/hypr/hyprland.lua && echo ok
   ```

2. **Clone outside `~/.config`,** for example in `~/Work` or `~`:

   ```bash
   git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
   cd hyprland_setup_at_omarcy
   ```

3. **Read `install.sh`** before running it, and preview it:

   ```bash
   ./install.sh --all --dry-run
   ```

4. **Ask the user which extras they want.** Don't turn these on by yourself:

   | Option | Adds | Tell the user |
   |---|---|---|
   | `--bar` | CPU, GPU and RAM on the bar | Third-party plugin (OmaStats) with a prebuilt program that keeps running in the background |
   | `--fonts` | Hack, Comic Shanns and Ubuntu Nerd Fonts | Needs their password |
   | `--brave` | Brave as the default browser | Needs their password if Brave isn't installed |
   | `--node` | Node.js LTS through mise | Changes the global Node.js version |

   If they already customized one of the files above, show them the difference first (`diff ~/.config/starship.toml starship.toml`) and ask whether to replace it or merge only some parts.

5. **Install** with the options they picked, for example:

   ```bash
   ./install.sh --bar --fonts
   ```

   Steps that need `sudo` open a window where the user types the password. Tell them to look for it. Never ask for the password in the chat.

6. **Check the result:**

   ```bash
   hyprctl configerrors                     # should print nothing
   hyprctl getoption decoration:rounding    # 10
   hyprctl getoption general:border_size    # 3
   ghostty +validate-config && echo ok
   omarchy default terminal                 # ghostty
   ```

   If Ghostty was just installed, wait until its window is finished before the last two.

7. **Report** what changed, what is still waiting for a password, and that `./install.sh --undo` puts the old files back. Ask the user to open a new Ghostty window to see it.

## Don't

- Don't run `install.sh` as root or with `sudo`.
- Don't clone this repo into `~/.config`, and don't copy the whole repo over it.
- Don't copy `hypr/monitors.lua`, `hypr/input.lua`, `omarchy/shell.json`, `mimeapps.list` or `pkglist.txt`. They belong to the author's machine: screen, keyboard, bar layout, app choices and package list.
- Don't edit files in `/usr/share/omarchy/`; updates overwrite them.
- Don't change the user's Git name, email or remotes.

## If something goes wrong

- **Hyprland reports errors:** run `./install.sh --undo`, then show the user the errors.
- **Corners stay square:** run `omarchy hyprland corners theme`.
- **Terminal has no blur:** open a new Ghostty window; open ones keep their old look.
- **Bar plugin isn't wanted:** run `omarchy plugin remove crmne.omastats`.
