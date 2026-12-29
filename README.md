# Hyprland Setup on Omarchy

**English** | [Bahasa Indonesia](README.id.md)

My personal settings for [Omarchy](https://omarchy.org) with Hyprland. Most of this is still the Omarchy default; only the items listed below were changed.

Made on Omarchy 4.6.3 and Hyprland 0.57.2. The Hyprland config here uses the Lua format (`.lua`), not `hyprland.conf`.

## What changed

### Window appearance: [`hypr/looknfeel.lua`](hypr/looknfeel.lua)

| Setting | Default | Here |
|---|---|---|
| Window corners (`rounding`) | 0 (square) | 10 |
| Border thickness (`border_size`) | 2 | 3 |
| Active window border color | Follows the theme | Rainbow gradient |
| Border animation (`borderangle`) | Off | Rotates continuously, about 5 seconds per turn |
| Blur (`blur`) | Off | On, for windows that ask for it |

No extra plugins needed.

### Terminal: [`ghostty/config`](ghostty/config)

| Setting | Default | Here |
|---|---|---|
| Font size (`font-size`) | 9 | 12 |
| Background opacity (`background-opacity`) | 1 (solid) | 0.90 |
| Blur behind the window (`background-blur`) | Off | On |
| Blinking cursor (`cursor-style-blink`) | Off | On |
| Cursor trail (`custom-shader`) | None | [`cursor_trail.glsl`](ghostty/shaders/cursor_trail.glsl) |

The cursor trail is a small shader similar to Kitty's `cursor_trail`. It appears when the cursor jumps, not during normal typing.

### Prompt: [`starship.toml`](starship.toml)

- You type on its own line, with a blank line below the path.
- A blank line separates each command from the next prompt, but not at the top of the window ([`bash/prompt-gap.sh`](bash/prompt-gap.sh)).
- The full path is shown, also inside Git repos.
- Git status is written out with counts, for example `+ 1 staged ? 2 untracked ⇡ 1 to push`. Only the branch name is shown when everything is clean.

### Bar: [`omarchy/shell.json`](omarchy/shell.json)

- Solid bar background (`opaque`).
- World clock: Jakarta, Los Angeles, New York, London, Dubai.
- CPU, GPU, and RAM usage plus CPU and GPU temperature on the left, shown by the third-party plugin [OmaStats](https://github.com/crmne/omastats).

### Default apps

| Purpose | App | File |
|---|---|---|
| Browser | Brave | [`mimeapps.list`](mimeapps.list) |
| Terminal | Ghostty | [`xdg-terminals.list`](xdg-terminals.list) |
| Node.js | LTS, through mise | [`mise/config.toml`](mise/config.toml) |

### Extra fonts

Hack Nerd Font, ComicShannsMono Nerd Font, Ubuntu Nerd Font, UbuntuMono Nerd Font, and Comic Neue. The system font is still JetBrainsMono Nerd Font.

The full package list is in [`pkglist.txt`](pkglist.txt).

## Install on a fresh Omarchy

### With an AI agent

Give your agent (Claude Code, Codex, and others) this message:

```text
Install the Omarchy setup from https://github.com/ivanhertanto/hyprland_setup_at_omarcy on this computer. Follow AI_INSTALL.md in that repo, and ask me which extras I want.
```

The guide it follows is [`AI_INSTALL.md`](AI_INSTALL.md).

### By yourself

```bash
git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
cd hyprland_setup_at_omarcy
./install.sh
```

This installs the window look, the terminal look, and the prompt, and makes Ghostty the default terminal. Your old files are backed up first.

| Option | Adds |
|---|---|
| `--bar` | CPU, GPU, and RAM on the bar |
| `--fonts` | Extra fonts |
| `--brave` | Brave as the default browser |
| `--node` | Node.js LTS through mise |
| `--all` | All of the above |
| `--dry-run` | Only shows what would happen |
| `--undo` | Puts the old files back |

For everything at once: `./install.sh --all`

## Install by hand

For Omarchy with Hyprland's Lua config. Starship and JetBrainsMono Nerd Font already come with Omarchy.

**1. Get the files**

```bash
git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
cd hyprland_setup_at_omarcy
```

**2. Back up your current settings**

```bash
mkdir -p ~/config-backup/hypr ~/config-backup/ghostty
cp ~/.config/hypr/looknfeel.lua ~/config-backup/hypr/
cp ~/.config/ghostty/config ~/config-backup/ghostty/
cp ~/.config/starship.toml ~/config-backup/
cp ~/.bashrc ~/config-backup/bashrc
```

**3. Copy the new settings**

```bash
mkdir -p ~/.config/ghostty/shaders
cp hypr/looknfeel.lua ~/.config/hypr/
cp ghostty/config ~/.config/ghostty/
cp ghostty/shaders/cursor_trail.glsl ~/.config/ghostty/shaders/
cp starship.toml ~/.config/
mkdir -p ~/.config/bash
cp bash/prompt-gap.sh ~/.config/bash/
grep -qxF 'source ~/.config/bash/prompt-gap.sh' ~/.bashrc || echo 'source ~/.config/bash/prompt-gap.sh' >> ~/.bashrc
```

**4. Apply them**

```bash
omarchy default terminal ghostty
omarchy hyprland corners theme
hyprctl reload
hyprctl configerrors
```

`hyprctl configerrors` should print nothing. Then open a new Ghostty window with Super + Enter.

These steps replace the Hyprland, Ghostty, and Starship files completely, and add one line to `~/.bashrc`. If you already customized them, copy only the parts you want.

### Optional

Brave as the default browser:

```bash
omarchy default browser brave
```

Extra fonts (Comic Neue comes from the AUR):

```bash
sudo pacman -S --needed ttf-hack-nerd otf-comicshanns-nerd ttf-ubuntu-nerd ttf-ubuntu-mono-nerd
yay -S ttf-comic-neue
```

System monitor on the bar (a third-party plugin that runs its own background program). The last line turns off its public IP lookup:

```bash
omarchy plugin add https://github.com/crmne/omastats.git --yes
omarchy plugin enable crmne.omastats --section left
omarchy bar set crmne.omastats modules "cpu,gpu,memory,sensors"
omarchy bar set crmne.omastats barSensors "cpu,gpu"
omarchy bar set crmne.omastats cpuStyle text
omarchy bar set crmne.omastats memoryStyle text
omarchy bar set crmne.omastats gpuStyle text
omarchy bar set crmne.omastats publicIp false --json
```

### Undo

```bash
cp ~/config-backup/hypr/looknfeel.lua ~/.config/hypr/
cp ~/config-backup/ghostty/config ~/.config/ghostty/
cp ~/config-backup/starship.toml ~/.config/
cp ~/config-backup/bashrc ~/.bashrc
hyprctl reload
```

## Adjusting the border

Everything is in `hypr/looknfeel.lua` (the comments in that file are in Indonesian):

- **Rotation speed:** change `speed`. Higher is slower.
- **Static rainbow:** put `-- ` in front of the `hl.animation` line.
- **Back to the theme color:** delete the "Border pelangi" (rainbow border) block and the `hl.animation` line.

## Adjusting the cursor trail

Change the numbers at the top of `ghostty/shaders/cursor_trail.glsl` (comments in Indonesian):

- **`DURATION`:** how long the trail lasts, in seconds.
- **`OPACITY`:** how strong the trail is, from 0.0 to 1.0.
- **`THRESHOLD`:** how far the cursor must jump before a trail appears. Use `0.0` to show it while typing too.

## Note

`.gitignore` ignores everything in `~/.config` except the files it names, because that folder also holds browser profiles.
