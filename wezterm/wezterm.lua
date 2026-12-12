-- WezTerm con los colores de iriidian77.
-- Va en %USERPROFILE%\.wezterm.lua. Cómo instalarlo y cambiarlo: 02-wezterm.md.
local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Abre directo en Linux. El nombre es el que muestra `wsl -l -v`, con WSL: delante.
config.default_domain = 'WSL:AlmaLinux-10'

-- Letra. JetBrains Mono ya viene dentro de WezTerm: no hay que instalarla.
config.font = wezterm.font 'JetBrains Mono'
config.font_size = 12

-- Ventana
config.initial_cols = 120
config.initial_rows = 32
config.window_padding = { left = 12, right = 12, top = 8, bottom = 8 }
config.window_background_opacity = 1.0 -- 0.9 deja ver un poco lo que hay detrás
config.audible_bell = 'Disabled'

-- Pestañas
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true

-- Colores
config.colors = {
  background = '#0a0c0c',
  foreground = '#e8e6df',
  cursor_bg = '#5eead4',
  cursor_border = '#5eead4',
  cursor_fg = '#0a0c0c',
  selection_bg = '#2b3b39',
  selection_fg = '#e8e6df',
  split = '#1d2625',
  --         negro      rojo       verde      amarillo   azul       magenta    cian       blanco
  ansi = { '#0a0c0c', '#ff5c57', '#35f0a1', '#f0abfc', '#818cf8', '#f0abfc', '#5eead4', '#e8e6df' },
  brights = { '#7e8783', '#ff5c57', '#35f0a1', '#f0abfc', '#818cf8', '#f0abfc', '#5eead4', '#ffffff' },
  tab_bar = {
    background = '#121716',
    active_tab = { bg_color = '#5eead4', fg_color = '#0a0c0c', intensity = 'Bold' },
    inactive_tab = { bg_color = '#121716', fg_color = '#7e8783' },
    inactive_tab_hover = { bg_color = '#1d2625', fg_color = '#e8e6df' },
    new_tab = { bg_color = '#121716', fg_color = '#7e8783' },
    new_tab_hover = { bg_color = '#1d2625', fg_color = '#e8e6df' },
  },
}

return config
