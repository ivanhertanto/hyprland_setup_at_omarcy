# Hyprland Setup di Omarchy

**Bahasa Indonesia** | [English](README.en.md)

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

Tidak perlu plugin tambahan.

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

## Catatan

`.gitignore` mengabaikan semua isi `~/.config` kecuali file yang disebut, karena folder itu juga berisi profil browser.
