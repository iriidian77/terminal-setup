# 1 · WSL y AlmaLinux 10

**WSL** (Windows Subsystem for Linux) corre un Linux real dentro de Windows, sin borrar nada ni
reiniciar para cambiar de sistema. Lo que instalas encima se llama **distribución** o *distro*: el
mismo Linux, empacado por distintos equipos.

## Antes de empezar

Presiona `Win+R`, escribe `winver` y da Enter. Necesitas Windows 11, o Windows 10 con compilación
19041 o mayor.

## Elegir la distro

Para aprender la terminal sirve cualquiera: los comandos de todos los días son los mismos. Cambian
el instalador de programas y cada cuánto hay que actualizar la versión completa.

| Distro | Instala con | Conviene si |
|---|---|---|
| **AlmaLinux 10** | `dnf` | Quieres estabilidad y aprender el Linux de muchos servidores de empresa. Tiene soporte hasta 2035 |
| Ubuntu LTS | `apt` | Quieres la que aparece en más tutoriales |
| Debian | `apt` | Quieres algo parecido a Ubuntu, más sobrio |
| Fedora | `dnf` | Quieres programas muy nuevos y no te importa actualizar de versión seguido |

Estos manuales usan **AlmaLinux 10**: es compatible con Red Hat Enterprise Linux, gratis, y no te
obliga a cambiar de versión en años. Puedes tener varias distros instaladas a la vez.

## Instalar

1. Clic derecho en el botón de Inicio → **Terminal (Administrador)** o **PowerShell (Administrador)**.
2. Instala WSL, todavía sin distro:

   **PowerShell**
   ```powershell
   wsl --install --no-distribution
   ```
3. Reinicia la computadora.
4. Abre PowerShell otra vez, actualiza WSL e instala AlmaLinux:

   **PowerShell**
   ```powershell
   wsl --update
   wsl --install AlmaLinux-10
   ```
5. Se abre Linux y te pide crear tu usuario:
   - **Usuario:** en minúsculas y sin espacios. No tiene que ser el de Windows.
   - **Contraseña:** mientras la escribes **no se ve nada en pantalla**. Es normal. Te la pide dos
     veces y la vas a usar para instalar programas.

Comprueba que quedó:

**PowerShell**
```powershell
wsl -l -v
```

Debe salir `AlmaLinux-10` con un `2` en la columna `VERSION`.

## Primeros pasos en Linux

Actualiza el sistema e instala lo que usan los demás manuales:

```bash
sudo dnf upgrade
sudo dnf install git tar curl
```

`sudo` ejecuta el comando como administrador y por eso pide tu contraseña. `dnf` es el instalador.

Luego descarga los archivos de este repositorio:

```bash
git clone https://github.com/iriidian77/terminal-setup.git ~/terminal-setup
```

## Dónde guardar tus proyectos

Guárdalos en tu carpeta de Linux (`~`, que es `/home/TU_USUARIO`), no en la de Windows: desde Linux
es mucho más rápida.

| Quiero ver... | Desde | Ruta |
|---|---|---|
| Archivos de Windows | Linux | `/mnt/c/Users/...` |
| Archivos de Linux | Explorador de Windows | `\\wsl.localhost\AlmaLinux-10\home\TU_USUARIO` |

Para abrir en el Explorador la carpeta de Linux en la que estás: `explorer.exe .`

## Comandos de WSL

Todos van en **PowerShell**:

| Comando | Qué hace |
|---|---|
| `wsl` | Entra a tu distro predeterminada |
| `wsl -d AlmaLinux-10` | Entra a una distro en particular |
| `wsl --set-default AlmaLinux-10` | La vuelve la predeterminada |
| `wsl -l -v` | Lista las instaladas y si están encendidas |
| `wsl -l -o` | Lista las que puedes instalar |
| `wsl --shutdown` | Apaga todo Linux. Es el "apagar y prender" cuando algo falla |
| `wsl --export AlmaLinux-10 alma.tar` | Guarda un respaldo completo en un archivo |
| `wsl --unregister AlmaLinux-10` | **Borra la distro con todos sus archivos.** No se puede deshacer |

## Si algo falla

- **Error `0x80370102`:** la virtualización está apagada. Se enciende en el BIOS de tu computadora,
  casi siempre en las opciones del procesador (*Virtualization*, *VT-x* o *SVM*).
- **La descarga se queda en 0.0%:** `wsl --install --web-download -d AlmaLinux-10`.
- **Olvidaste tu contraseña de Linux:** en PowerShell, `wsl -d AlmaLinux-10 -u root passwd TU_USUARIO`.
- **AlmaLinux 10 no arranca en una computadora vieja:** la versión normal pide un procesador
  x86-64-v3, de 2013 aproximadamente en adelante. Hay una edición para procesadores anteriores
  (`x64_v2`) en la [guía de AlmaLinux para WSL](https://wiki.almalinux.org/documentation/wsl.html).

Fuentes: [instalar WSL](https://learn.microsoft.com/windows/wsl/install) ·
[comandos de WSL](https://learn.microsoft.com/windows/wsl/basic-commands) ·
[AlmaLinux en WSL](https://wiki.almalinux.org/documentation/wsl.html)

Siguiente: [2 · WezTerm](02-wezterm.md)
