# 2 · WezTerm

La terminal es la ventana donde escribes comandos. **WezTerm** es una que se configura con un solo
archivo de texto: guardas ese archivo y recuperas tu terminal igual en cualquier computadora.

## Instalar

**PowerShell**
```powershell
winget install wez.wezterm
```

Si `winget` no existe en tu Windows, descarga el instalador (`setup.exe`) de
[wezterm.org](https://wezterm.org/install/windows.html). Para actualizarlo después:
`winget upgrade wez.wezterm`.

## Configurar

WezTerm lee el archivo `.wezterm.lua` de tu carpeta de usuario de Windows. Si ya tienes uno, guarda
una copia: este comando lo reemplaza.

**PowerShell**
```powershell
curl.exe -L -o "$HOME\.wezterm.lua" https://raw.githubusercontent.com/iriidian77/terminal-setup/main/wezterm/wezterm.lua
```

Abre WezTerm. Debe entrar directo a Linux, con fondo casi negro y cursor turquesa.

## Personalizar

Abre el archivo con el Bloc de notas:

**PowerShell**
```powershell
notepad "$HOME\.wezterm.lua"
```

Al guardar, WezTerm aplica los cambios solo. Si te equivocas, muestra una ventana con el error y la
línea donde está.

| Quiero... | Cambia |
|---|---|
| Letra más grande | `config.font_size = 14` |
| Otra letra | `config.font = wezterm.font 'Cascadia Code'`. Debe estar instalada en Windows |
| Ventana más grande al abrir | `config.initial_cols` (ancho) y `config.initial_rows` (alto) |
| Fondo transparente | `config.window_background_opacity = 0.9` |
| Abrir otra distro | `config.default_domain = 'WSL:Ubuntu'`, con el nombre que da `wsl -l -v` |
| Abrir PowerShell | Cambia la línea de `default_domain` por `config.default_prog = { 'powershell.exe' }` |
| Ver siempre las pestañas | `config.hide_tab_bar_if_only_one_tab = false` |

**Otros colores.** WezTerm trae cientos de temas. Elige uno en la
[galería](https://wezterm.org/colorschemes/index.html), borra todo el bloque `config.colors = { ... }`
y pon en su lugar:

```lua
config.color_scheme = 'Catppuccin Mocha'
```

## Atajos

| Atajo | Qué hace |
|---|---|
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | Copiar / pegar |
| `Ctrl+Shift+T` / `Ctrl+Shift+W` | Abrir / cerrar pestaña |
| `Ctrl+Tab` | Pestaña siguiente |
| `Ctrl` con `+`, `-` o `0` | Agrandar, achicar o restablecer la letra |
| `Alt+Enter` | Pantalla completa |
| `Ctrl+Shift+F` | Buscar en lo que ya salió en pantalla |
| `Ctrl+Shift+P` | Buscador de todas las acciones |

Copiar lleva `Shift` porque `Ctrl+C` ya tiene otro trabajo en la terminal: detener el programa que
está corriendo.

WezTerm también divide la ventana, pero aquí eso lo hace Zellij: sus paneles siguen vivos aunque
cierres la ventana.

## Si algo falla

- **No entra a Linux:** el nombre de `default_domain` debe ser idéntico al de `wsl -l -v`, con `WSL:`
  delante.
- **No toma tu configuración:** revisa que el archivo no se llame `.wezterm.lua.txt`. El Bloc de notas
  a veces agrega el `.txt`.
- **Se cierra solo al mostrar ciertos símbolos:** puede ser una letra dañada en Windows
  ([caso 3120](https://github.com/wezterm/wezterm/issues/3120)). Agrega
  `config.font_locator = 'ConfigDirsOnly'` para que use solo las letras que trae.

Fuentes: [instalación](https://wezterm.org/install/windows.html) ·
[configuración](https://wezterm.org/config/files.html) ·
[atajos](https://wezterm.org/config/default-keys.html)

Anterior: [1 · WSL y AlmaLinux 10](01-wsl-almalinux.md) · Siguiente: [3 · Zellij](03-zellij.md)
