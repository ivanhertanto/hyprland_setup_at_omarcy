-- Change the default Omarchy look'n'feel.

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })
hl.config({
  decoration = {
    rounding = 10,

    -- Izinkan blur di belakang window yang memintanya, seperti Ghostty
    -- (background-blur). Dock glassy Omarchy mengatur kekuatannya.
    blur = {
      enabled = true,
    },
  },
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })

-- Border pelangi untuk window aktif (menimpa warna border dari tema).
hl.config({
  general = {
    border_size = 3,
    col = {
      active_border = {
        colors = {
          "rgba(ff5555ff)", -- merah
          "rgba(ffb86cff)", -- oranye
          "rgba(f1fa8cff)", -- kuning
          "rgba(50fa7bff)", -- hijau
          "rgba(8be9fdff)", -- biru muda
          "rgba(bd93f9ff)", -- ungu
          "rgba(ff5555ff)", -- merah lagi, supaya sambungannya halus
        },
        angle = 45,
      },
    },
  },
})

-- Putar warnanya terus-menerus. speed dalam 0,1 detik: makin besar makin lambat.
hl.animation({ leaf = "borderangle", enabled = true, speed = 50, bezier = "linear", style = "loop" })
