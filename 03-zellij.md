# 3 · Zellij

**Zellij** divide una terminal en paneles y pestañas, y guarda todo en una **sesión** que sigue
corriendo aunque cierres la ventana. Sirve para tener el editor, el servidor y los comandos a la
vista al mismo tiempo.

- **Panel:** un pedazo de la pantalla con su propia terminal.
- **Pestaña:** una pantalla completa de paneles.
- **Sesión:** el conjunto de pestañas de un proyecto.

## Instalar

Zellij es un solo archivo. Esto baja la versión más reciente y la deja disponible para todo el sistema:

```bash
cd /tmp
curl -LO https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-gnu.tar.gz
sudo tar -xzf zellij-x86_64-unknown-linux-gnu.tar.gz -C /usr/local/bin
zellij --version
```

Para actualizarlo, repite los mismos comandos. Si tu procesador es ARM, cambia `x86_64` por `aarch64`.

## Configurar

Si ya usabas Zellij, guarda una copia de `~/.config/zellij/config.kdl`: esto lo reemplaza.

```bash
mkdir -p ~/.config/zellij/themes
cp ~/terminal-setup/zellij/config.kdl ~/.config/zellij/
cp ~/terminal-setup/zellij/themes/iriidian.kdl ~/.config/zellij/themes/
```

## Cómo funciona: los modos

Abre Zellij con `zellij`. La barra de abajo muestra los modos. Cada uno se abre con `Ctrl` y una
letra; después presionas **una tecla sola** para la acción. La barra cambia y te dice qué puedes
presionar, así que no hay que memorizar todo. `Esc` sale de cualquier modo.

Ejemplo: `Ctrl+P` `r` abre un panel a la derecha.

| Modo | Entra con | Para |
|---|---|---|
| Panel | `Ctrl+P` | Abrir, cerrar y acomodar paneles |
| Pestaña | `Ctrl+T` | Abrir, cerrar y renombrar pestañas |
| Tamaño | `Ctrl+N` | Agrandar o achicar un panel |
| Mover | `Ctrl+H` | Cambiar un panel de lugar |
| Desplazar | `Ctrl+S` | Subir a leer lo que ya pasó y buscar |
| Sesión | `Ctrl+O` | Salir sin cerrar y cambiar de sesión |
| Bloqueo | `Ctrl+G` | Apagar los atajos de Zellij; otra vez `Ctrl+G` los regresa |

### Lo de todos los días, sin entrar a un modo

| Atajo | Qué hace |
|---|---|
| `Alt+N` | Panel nuevo |
| `Alt` y flechas | Ir al panel de al lado (o a la pestaña, si ya no hay más paneles) |
| `Alt+F` | Mostrar u ocultar un panel flotante |
| `Alt` con `+` o `-` | Agrandar o achicar el panel |
| `Ctrl+Q` | **Cerrar Zellij con todo lo que está corriendo** |

### Paneles: `Ctrl+P` y luego...

| Tecla | Qué hace |
|---|---|
| `r` / `d` | Abrir a la derecha / abajo |
| `x` | Cerrar el panel |
| `f` | Pantalla completa; otra vez lo regresa |
| `w` | Mostrar u ocultar los flotantes |
| `e` | Volver flotante un panel fijo, o al revés |
| `c` | Ponerle nombre |

### Pestañas: `Ctrl+T` y luego...

| Tecla | Qué hace |
|---|---|
| `n` / `x` | Nueva / cerrar |
| `r` | Cambiar el nombre |
| `1` a `9` | Ir a esa pestaña |
| Flechas | Anterior o siguiente |
| `s` | Escribir en todos los paneles de la pestaña a la vez; repítelo para apagarlo |

### Leer y buscar: `Ctrl+S` y luego...

| Tecla | Qué hace |
|---|---|
| Flechas, `RePág`, `AvPág` | Moverte |
| `s`, tu texto y Enter | Buscar; `n` y `p` van al resultado siguiente o anterior |
| `e` | Abrir todo el texto del panel en tu editor |

Para que `e` abra Vim, ejecuta esto una vez y abre una terminal nueva:

```bash
echo 'export EDITOR=vim' >> ~/.bashrc
```

## Sesiones

Es lo mejor de Zellij: `Ctrl+O` `d` te saca **sin apagar nada**. Mañana vuelves y todo sigue ahí.

| Comando | Qué hace |
|---|---|
| `zellij -s blog` | Crea una sesión llamada `blog` |
| `zellij ls` | Lista las sesiones |
| `zellij attach blog` | Vuelve a entrar a `blog` |
| `zellij attach -c blog` | Entra a `blog`, o la crea si no existe |
| `zellij kill-session blog` | La apaga |
| `zellij delete-session blog` | Borra una sesión ya apagada |

Dentro de Zellij, `Ctrl+O` `w` abre el administrador para cambiar de una sesión a otra.

Las sesiones que dicen `EXITED` están apagadas, pero Zellij recuerda sus paneles: con `attach` las
reconstruye. Los programas que tenían abiertos no arrancan solos; te pide Enter en cada uno.
Apagar la computadora o usar `wsl --shutdown` también las deja así.

## Ejecutar un comando en otro panel

| Comando | Qué hace |
|---|---|
| `zellij run -- npm test` | Lo corre en un panel nuevo y, al terminar, dice si falló |
| `zellij run -f -- htop` | Igual, en un panel flotante |
| `zellij edit notas.md` | Abre el archivo en un panel nuevo con tu editor |

## Guardar un acomodo de paneles

Un *layout* abre tus paneles ya acomodados. Crea `~/.config/zellij/layouts/codigo.kdl`:

```bash
mkdir -p ~/.config/zellij/layouts
vim ~/.config/zellij/layouts/codigo.kdl
```

```text
layout {
    pane size=1 borderless=true {
        plugin location="tab-bar"
    }
    pane split_direction="vertical" {
        pane size="65%" focus=true
        pane split_direction="horizontal" {
            pane
            pane
        }
    }
    pane size=1 borderless=true {
        plugin location="status-bar"
    }
}
```

Ábrelo con `zellij -l codigo`: un panel grande a la izquierda y dos chicos a la derecha.

## Personalizar

Todo va en `~/.config/zellij/config.kdl`:

| Quiero... | Escribe |
|---|---|
| Otro tema | `theme "dracula"`. Ver la [lista](https://zellij.dev/documentation/theme-list.html) |
| Paneles sin marco | `pane_frames false` |
| Que no choque con otros programas | `default_mode "locked"` |

## Cuando un atajo choca con otro programa

Zellij recibe las teclas primero. Si un programa necesita `Ctrl+O`, `Ctrl+P`, `Ctrl+N` u otra de la
tabla de modos, presiona `Ctrl+G`, úsalo, y `Ctrl+G` otra vez al terminar. Con
`default_mode "locked"` es al revés: Zellij empieza bloqueado y presionas `Ctrl+G` para usarlo.

Cuidado con `Ctrl+Q`: si solo quieres salir, usa `Ctrl+O` `d`.

Fuentes: [documentación de Zellij](https://zellij.dev/documentation/) ·
[atajos de fábrica](https://github.com/zellij-org/zellij/blob/main/zellij-utils/assets/keybinds/default.kdl)

Anterior: [2 · WezTerm](02-wezterm.md) · Siguiente: [4 · Vim](04-vim.md)
