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
| Cursor trail (`custom-shader`) | None | [`cursor_trail.glsl`](ghostty/shaders/cursor_trail.glsl) |

The cursor trail is a small shader similar to Kitty's `cursor_trail`. It appears when the cursor jumps, not during normal typing.

### Bar: [`omarchy/shell.json`](omarchy/shell.json)

- Solid bar background (`opaque`).
- World clock: Jakarta, Los Angeles, New York, London, Dubai.

### Default apps

| Purpose | App | File |
|---|---|---|
| Browser | Brave | [`mimeapps.list`](mimeapps.list) |
| Terminal | Ghostty | [`xdg-terminals.list`](xdg-terminals.list) |
| Node.js | LTS, through mise | [`mise/config.toml`](mise/config.toml) |

### Extra fonts

Hack Nerd Font, ComicShannsMono Nerd Font, Ubuntu Nerd Font, UbuntuMono Nerd Font, and Comic Neue. The system font is still JetBrainsMono Nerd Font.

The full package list is in [`pkglist.txt`](pkglist.txt).

## How to use

Don't overwrite your whole `~/.config`. Take only the parts you like.

To use the window appearance, back up your own file first, then copy this one:

```bash
git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
cp ~/.config/hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua.bak
cp hyprland_setup_at_omarcy/hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua
hyprctl reload
hyprctl configerrors
```

If the corners don't change, run `omarchy hyprland corners theme`, because the `sharp` and `rounded` options override the number in the file.

To use the terminal look, copy the shader:

```bash
mkdir -p ~/.config/ghostty/shaders
cp hyprland_setup_at_omarcy/ghostty/shaders/cursor_trail.glsl ~/.config/ghostty/shaders/
```

Then add these lines to `~/.config/ghostty/config` and press Ctrl + Shift + , to reload:

```
background-opacity = 0.90
background-blur = true
custom-shader = ~/.config/ghostty/shaders/cursor_trail.glsl
```

Default apps can be set with Omarchy commands:

```bash
omarchy default browser brave
omarchy default terminal ghostty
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
