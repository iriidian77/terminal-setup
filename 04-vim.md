# 4 · Vim

**Vim** es un editor que vive en la terminal y se maneja con el teclado. Con esta configuración
reconoce el lenguaje en que programas, colorea el código, numera las líneas, completa lo que escribes
y marca los errores.

## Lo mínimo para no quedarte atrapado

Vim tiene **modos**: la misma tecla hace cosas distintas según en cuál estés. La esquina de abajo a la
izquierda te dice el actual.

| Modo | Para | Entra con |
|---|---|---|
| NORMAL | Moverte y dar órdenes. Aquí empiezas | `Esc` |
| INSERTAR | Escribir | `i` |
| VISUAL | Seleccionar | `v`, o `V` por líneas completas |
| COMANDO | Guardar, salir, buscar archivos | `:` |

| Escribe, en modo normal | Qué hace |
|---|---|
| `:w` Enter | Guardar |
| `:q` Enter | Salir |
| `:wq` Enter | Guardar y salir |
| `:q!` Enter | Salir sin guardar |
| `u` / `Ctrl+R` | Deshacer / rehacer |

Si te pierdes: `Esc`. Para practicar, cuando ya esté instalado ejecuta `vimtutor es`: es un curso
corto que viene con Vim.

## Instalar

1. Vim y Node.js. Varios de los programas que analizan código necesitan Node.js:

   ```bash
   sudo dnf install vim-enhanced nodejs nodejs-npm
   ```
2. El instalador de complementos, [vim-plug](https://github.com/junegunn/vim-plug):

   ```bash
   curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
   ```
3. La configuración y los colores. Si ya tienes un `~/.vimrc`, guarda una copia: esto lo reemplaza.

   ```bash
   mkdir -p ~/.vim/colors
   cp ~/terminal-setup/vim/colors/iriidian.vim ~/.vim/colors/
   cp ~/terminal-setup/vim/vimrc ~/.vimrc
   ```
4. Los complementos:

   ```bash
   vim +PlugInstall
   ```

   Cuando diga `Finishing ... Done!`, sal con `:qa`.

## Activar tu lenguaje

Los colores funcionan de inmediato en casi cualquier lenguaje: Vim lo reconoce por el nombre del
archivo y lo escribe en la barra de abajo. Para tener además autocompletado y errores hace falta un
**servidor de lenguaje**, el programa que entiende el código. Se instala una vez por lenguaje:

1. Abre un archivo de ese lenguaje, por ejemplo `vim hola.py`.
2. Escribe `:LspInstallServer` y Enter, y confirma.
3. Al terminar, cierra y vuelve a abrir el archivo.

Sirve para Python, JavaScript, TypeScript, HTML, CSS, Bash y
[muchos más](https://github.com/mattn/vim-lsp-settings#supported-languages). Si algo no responde,
`:LspStatus` dice si el servidor está corriendo.

## Atajos

`Espacio` es la barra espaciadora. Todos se usan en modo normal, salvo donde se indica.

| Atajo | Qué hace |
|---|---|
| `Espacio` `e` | Mostrar u ocultar el árbol de archivos |
| `Espacio` `t` | Abrir una terminal abajo; se cierra con `exit` |
| `Espacio` `w` | Guardar |
| `Espacio` `h` | Quitar el resaltado de la búsqueda |
| `Espacio` `v` | Seleccionar en bloque (columnas) |
| `Espacio` `y`, con texto seleccionado | Copiar al portapapeles de Windows |
| `/texto` Enter | Buscar; `n` y `N` van al siguiente y al anterior |
| `Ctrl+W` y una flecha | Pasar a la ventana de al lado. También sirve el mouse |

**Con servidor de lenguaje:**

| Atajo | Qué hace |
|---|---|
| `Tab` / `Shift+Tab`, al escribir | Recorrer las sugerencias; `Enter` acepta |
| `K` | Ver la documentación de lo que está bajo el cursor |
| `g` `d` | Ir a donde se definió. `Ctrl+O` regresa |
| `g` `r` | Ver dónde se usa |
| `]` `g` / `[` `g` | Error siguiente / anterior |
| `Espacio` `r` `n` | Cambiar un nombre en todo el proyecto |
| `Espacio` `f` | Dar formato al archivo, si el servidor sabe hacerlo |

**En el árbol de archivos:** `Enter` abre, `s` abre a un lado, `m` muestra el menú para crear,
renombrar o borrar, y `?` enseña la ayuda.

Dentro de Zellij, `Ctrl+O` lo recibe Zellij: presiona `Ctrl+G` antes, o usa dos veces la comilla
invertida (`` ` ` ``) para volver a donde estabas en el mismo archivo.

## Personalizar

Edita `~/.vimrc`. Cada línea tiene su comentario; los cambios se ven al volver a abrir Vim.

| Quiero... | Cambia |
|---|---|
| Sangría de 2 espacios | `set tabstop=2 softtabstop=2 shiftwidth=2` |
| Números relativos al cursor | Agrega `set relativenumber` |
| Que las líneas largas no se doblen | Agrega `set nowrap` |
| Quitar las guías verticales | Borra la línea `set list listchars=...` |
| Otro tema | `colorscheme habamax`. `:colorscheme` seguido de espacio y `Tab` los lista |
| Cambiar un color del tema | La paleta, al inicio de `~/.vim/colors/iriidian.vim` |
| Agregar un complemento | Una línea `Plug 'autor/nombre'` junto a las demás y `:PlugInstall` |

`:PlugUpdate` actualiza los complementos.

## Si algo falla

- **`Unknown function: plug#begin`:** falta el paso 2 de la instalación.
- **`Cannot find color scheme 'iriidian'`:** falta copiar el archivo de colores del paso 3.
- **Colores apagados o raros:** tu terminal no maneja color de 24 bits. WezTerm sí.
- **No salen sugerencias:** ejecuta `:LspStatus`. Si no aparece nada, instala el servidor con
  `:LspInstallServer`.
- **El mouse selecciona dentro de Vim y quieres copiar como siempre:** mantén `Shift` mientras
  arrastras.

Fuentes: [vim-plug](https://github.com/junegunn/vim-plug) ·
[vim-lsp](https://github.com/prabirshrestha/vim-lsp) ·
[vim-lsp-settings](https://github.com/mattn/vim-lsp-settings) ·
[NERDTree](https://github.com/preservim/nerdtree)

Anterior: [3 · Zellij](03-zellij.md) · [Inicio](README.md)
