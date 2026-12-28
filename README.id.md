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
| Jejak kursor (`custom-shader`) | Tidak ada | [`cursor_trail.glsl`](ghostty/shaders/cursor_trail.glsl) |

Jejak kursornya memakai shader kecil, mirip `cursor_trail` di Kitty. Jejak muncul saat kursor melompat, bukan saat mengetik biasa.

### Bar: [`omarchy/shell.json`](omarchy/shell.json)

- Latar bar dibuat solid (`opaque`).
- Jam dunia: Jakarta, Los Angeles, New York, London, Dubai.

### Aplikasi default

| Kebutuhan | Aplikasi | File |
|---|---|---|
| Browser | Brave | [`mimeapps.list`](mimeapps.list) |
| Terminal | Ghostty | [`xdg-terminals.list`](xdg-terminals.list) |
| Node.js | LTS, lewat mise | [`mise/config.toml`](mise/config.toml) |

### Font tambahan

Hack Nerd Font, ComicShannsMono Nerd Font, Ubuntu Nerd Font, UbuntuMono Nerd Font, dan Comic Neue. Font sistem tetap JetBrainsMono Nerd Font.

Daftar lengkap paket ada di [`pkglist.txt`](pkglist.txt).

## Cara memakai

Jangan menimpa seluruh `~/.config`. Ambil bagian yang Anda suka saja.

Untuk memakai tampilan window-nya, cadangkan file Anda dulu, lalu salin:

```bash
git clone https://github.com/ivanhertanto/hyprland_setup_at_omarcy.git
cp ~/.config/hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua.bak
cp hyprland_setup_at_omarcy/hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua
hyprctl reload
hyprctl configerrors
```

Kalau sudutnya tidak berubah, jalankan `omarchy hyprland corners theme`, karena pilihan `sharp` dan `rounded` menimpa angka di file.

Untuk memakai tampilan terminalnya, salin shader-nya:

```bash
mkdir -p ~/.config/ghostty/shaders
cp hyprland_setup_at_omarcy/ghostty/shaders/cursor_trail.glsl ~/.config/ghostty/shaders/
```

Lalu tambahkan baris ini di `~/.config/ghostty/config` dan tekan Ctrl + Shift + , untuk memuat ulang:

```
background-opacity = 0.90
background-blur = true
custom-shader = ~/.config/ghostty/shaders/cursor_trail.glsl
```

Aplikasi default bisa diatur dengan perintah Omarchy:

```bash
omarchy default browser brave
omarchy default terminal ghostty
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
