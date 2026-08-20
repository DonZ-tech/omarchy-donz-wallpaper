# Donz wallpapers

Un widget de barra para [Omarchy](https://omarchy.org/) (shell Quickshell) que
cicla el **estilo de un living wallpaper** desde un solo icono.

```
☰  Topografía   →   ≋  Flow field   →   ◯  Jardín zen   →   ☰ ...
```

Cada click cambia el estilo y regenera el fondo. El icono refleja el estilo
activo y el tooltip indica a cuál saltarás.

## Cómo funciona

El widget no genera imágenes: delega en un **CLI de wallpaper** que tú
proporcionas. Ese comando solo tiene que cumplir un contrato mínimo:

- `<command> status` → imprime una línea JSON (formato tipo waybar) con al
  menos la clave `class`, uno de `topo` | `flow` | `zen`:

  ```json
  {"text":"⛰","class":"topo","tooltip":"Wallpaper: Topografía"}
  ```

- `<command> cycle` → avanza al siguiente estilo y aplica el fondo.

Por defecto el comando es `mwm-wallpaper-style`, pero puedes apuntar a
cualquier script tuyo con el ajuste `command`.

## Instalación

```bash
git clone https://github.com/DonZ-tech/omarchy-donz-wallpaper \
  ~/.config/omarchy/plugins/donz.wallpaper
omarchy plugin validate ~/.config/omarchy/plugins/donz.wallpaper
omarchy plugin enable donz.wallpaper --section right
```

Luego reinicia el shell:

```bash
omarchy restart shell
```

## Configuración

Por instancia en `~/.config/omarchy/shell.json`:

| Ajuste        | Tipo    | Defecto              | Significado |
|---------------|---------|----------------------|-------------|
| `command`     | string  | `mwm-wallpaper-style`| CLI (en el PATH) con `status` y `cycle`. |
| `pollSeconds` | integer | `15`                 | Cada cuánto relee el estilo activo (5–600). |

## Nota para Omarchy 4.0 (Quickshell)

El plugin de fondo de Quickshell ignora un `set` si la ruta coincide con la
actual (`finalPath === currentBackground`). Si tu CLI reaplica **siempre el
mismo fichero**, el shell no repintará aunque cambie el contenido. Solución:
aplica el fondo desde una **ruta única cada vez** (por ejemplo copiando a
`bg-<timestamp>.png` antes de `omarchy-theme-bg-set`). Así el shell detecta el
cambio y hace la transición.

## Licencia

MIT · Don Z
