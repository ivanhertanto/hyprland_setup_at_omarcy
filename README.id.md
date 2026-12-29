# Hyprland Setup di Omarchy

[English](README.md) | **Bahasa Indonesia**

Setting pribadi untuk [Omarchy](https://omarchy.org) dengan Hyprland. Isinya sebagian besar masih bawaan Omarchy; yang diubah hanya yang tercantum di bawah.

Dibuat di Omarchy 4.6.3 dan Hyprland 0.57.2. Config Hyprland di sini memakai format Lua (`.lua`), bukan `hyprland.conf`.

## Yang diubah

### Tampilan window: [`hypr/looknfeel.lua`](hypr/looknfeel.lua)

| Setting | Bawaan | Di sini |
|---|---|---|
| Sudut window (`rounding`) | 0 (siku) | 10 |
| Ketebalan border (`border_size`) | 2 | 3 |
| Warna border window aktif | Mengikuti tema | Gradasi pelangi |
| Animasi border (`borderangle`) | Mati | Berputar terus, sekitar 5 detik per putaran |
| Blur (`blur`) | Mati | Menyala, untuk window yang memintanya |

Tidak perlu plugin tambahan.

### Terminal: [`ghostty/config`](ghostty/config)

| Setting | Bawaan | Di sini |
|---|---|---|
| Ukuran font (`font-size`) | 9 | 12 |
| Kepekatan latar (`background-opacity`) | 1 (solid) | 0.90 |
| Blur di belakang window (`background-blur`) | Mati | Menyala |
| Kursor berkedip (`cursor-style-blink`) | Mati | Menyala |
| Jejak kursor (`custom-shader`) | Tidak ada | [`cursor_trail.glsl`](ghostty/shaders/cursor_trail.glsl) |

Jejak kursornya memakai shader kecil, mirip `cursor_trail` di Kitty. Jejak muncul saat kursor melompat, bukan saat mengetik biasa.

### Prompt: [`starship.toml`](starship.toml)

- Tempat mengetik ada di baris sendiri, dengan satu baris kosong di bawah path.
- Ada satu baris kosong antara hasil perintah dan prompt berikutnya, tapi tidak di baris paling atas jendela ([`bash/prompt-gap.sh`](bash/prompt-gap.sh)).
- Path ditampilkan lengkap, juga di dalam repo Git.
- Status Git ditulis dengan kata dan jumlahnya, misalnya `+ 1 staged ? 2 untracked ⇡ 1 to push`. Kalau semuanya bersih, hanya nama branch yang tampil.

### Bar: [`omarchy/shell.json`](omarchy/shell.json)

- Latar bar dibuat solid (`opaque`).
- Jam dunia: Jakarta, Los Angeles, New York, London, Dubai.
- Penggunaan CPU, GPU, dan RAM serta suhu CPU dan GPU di kiri, lewat plugin pihak ketiga [OmaStats](https://github.com/crmne/omastats).

### Aplikasi default

| Kebutuhan | Aplikasi | File |
|---|---|---|
| Browser | Brave | [`mimeapps.list`](mimeapps.list) |
| Terminal | Ghostty | [`xdg-terminals.list`](xdg-terminals.list) |
| Node.js | LTS, lewat mise | [`mise/config.toml`](mise/config.toml) |

### Font tambahan

Hack Nerd Font, ComicShannsMono Nerd Font, Ubuntu Nerd Font, UbuntuMono Nerd Font, dan Comic Neue. Font sistem tetap JetBrainsMono Nerd Font.

Daftar lengkap paket ada di [`pkglist.txt`](pkglist.txt).

## Install di Omarchy yang baru

### Lewat AI

Kirim pesan ini ke AI Anda (Claude Code, Codex, dan lainnya):

```text
Pasang setup Omarchy dari https://github.com/ivanhertanto/hyprland_setup_at_omarcy di komputer ini. Ikuti AI_INSTALL.md di repo itu, dan tanyakan tambahan mana yang saya mau.
```

Panduan yang diikutinya ada di [`AI_INSTALL.md`](AI_INSTALL.md).

### Sendiri

```bash
git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
cd hyprland_setup_at_omarcy
./install.sh
```

Ini memasang tampilan window, tampilan terminal, dan prompt, serta menjadikan Ghostty terminal default. File lama Anda dicadangkan dulu.

| Opsi | Tambahannya |
|---|---|
| `--bar` | CPU, GPU, dan RAM di bar |
| `--fonts` | Font tambahan |
| `--brave` | Brave sebagai browser default |
| `--node` | Node.js LTS lewat mise |
| `--all` | Semua di atas |
| `--dry-run` | Hanya menampilkan apa yang akan dilakukan |
| `--undo` | Mengembalikan file lama |

Untuk memasang semuanya sekaligus: `./install.sh --all`

## Install manual

Untuk Omarchy dengan config Hyprland format Lua. Starship dan JetBrainsMono Nerd Font sudah termasuk di Omarchy.

**1. Ambil file-nya**

```bash
git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
cd hyprland_setup_at_omarcy
```

**2. Cadangkan setting Anda yang sekarang**

```bash
mkdir -p ~/config-backup/hypr ~/config-backup/ghostty
cp ~/.config/hypr/looknfeel.lua ~/config-backup/hypr/
cp ~/.config/ghostty/config ~/config-backup/ghostty/
cp ~/.config/starship.toml ~/config-backup/
cp ~/.bashrc ~/config-backup/bashrc
```

**3. Salin setting yang baru**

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

**4. Terapkan**

```bash
omarchy default terminal ghostty
omarchy hyprland corners theme
hyprctl reload
hyprctl configerrors
```

`hyprctl configerrors` seharusnya tidak menampilkan apa-apa. Setelah itu, buka jendela Ghostty baru dengan Super + Enter.

Langkah ini mengganti file Hyprland, Ghostty, dan Starship sepenuhnya, dan menambahkan satu baris ke `~/.bashrc`. Kalau Anda sudah pernah mengubahnya, salin bagian yang Anda perlukan saja.

### Opsional

Brave sebagai browser default:

```bash
omarchy default browser brave
```

Font tambahan (Comic Neue berasal dari AUR):

```bash
sudo pacman -S --needed ttf-hack-nerd otf-comicshanns-nerd ttf-ubuntu-nerd ttf-ubuntu-mono-nerd
yay -S ttf-comic-neue
```

Monitor sistem di bar (plugin pihak ketiga yang menjalankan programnya sendiri di latar belakang). Baris terakhir mematikan pencarian IP publiknya:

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

### Mengembalikan

```bash
cp ~/config-backup/hypr/looknfeel.lua ~/.config/hypr/
cp ~/config-backup/ghostty/config ~/.config/ghostty/
cp ~/config-backup/starship.toml ~/.config/
cp ~/config-backup/bashrc ~/.bashrc
hyprctl reload
```

## Menyesuaikan border

Semuanya ada di `hypr/looknfeel.lua`:

- **Kecepatan putaran:** ubah `speed`. Makin besar makin lambat.
- **Pelangi diam:** beri `-- ` di depan baris `hl.animation`.
- **Kembali ke warna tema:** hapus blok "Border pelangi" dan baris `hl.animation`.

## Menyesuaikan jejak kursor

Ubah angka di bagian atas `ghostty/shaders/cursor_trail.glsl`:

- **`DURATION`:** lama jejak dalam detik.
- **`OPACITY`:** kepekatan jejak, 0.0 sampai 1.0.
- **`THRESHOLD`:** jarak lompatan minimum supaya jejak muncul. Isi `0.0` supaya muncul juga saat mengetik.

## Catatan

`.gitignore` mengabaikan semua isi `~/.config` kecuali file yang disebut, karena folder itu juga berisi profil browser.
