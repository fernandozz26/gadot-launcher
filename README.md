# UI Games Launcher

Proyecto Godot para una interfaz estilo Big Picture que funcione en macOS, Linux y Windows.

## Estructura recomendada

- `scenes/`
  - escenas principales de Godot (`.tscn`)
- `scripts/`
  - `core/`: modelos y lógica de dominio
  - `ui/`: controladores de interfaz y componentes UI
  - `input/`: abstracción de entradas para teclado y gamepad
  - `platform/`: detección y adaptaciones específicas por SO
  - `services/`: lanzamiento de aplicaciones, lectura de datos y gestión de biblioteca
- `assets/`
  - `icons/`, `fonts/`, `sounds/`
- `data/`
  - configuración de juegos, aplicaciones y colecciones
- `docs/`
  - documentación de contexto y guías para agentes

## Buenas prácticas de organización

1. Separar la lógica del dominio (`core`) de la interfaz (`ui`).
2. Mantener los scripts de plataforma juntos en `scripts/platform` para aislar diferencias entre macOS, Linux y Windows.
3. Usar acciones de entrada consolidada en `scripts/input` para soportar teclado y mando sin condicionar el resto del código.
4. Mantener datos de aplicaciones y configuraciones en `data/` para poder leerlos desde el proyecto.
5. Guardar la documentación de contexto y los flujos de trabajo de los agentes en `docs/`.

## Cómo probarlo

- Abre Godot y carga `res://scenes/launcher_main.tscn`.
- Usa `F6` para ejecutar la escena actual o `F5` para ejecutar el proyecto completo.
- Revisa `docs/GODOT_USAGE.md` si no estás familiarizado con el editor.
