# Contexto del proyecto para agentes

## Objetivo principal

Este proyecto es una interfaz lanzador para Godot con estilo Big Picture, diseñada para:
- seleccionar juegos, programas y otras aplicaciones
- funcionar en macOS, Linux y Windows
- funcionar con teclado y con controlador (gamepad)

## Arquitectura recomendada

### 1. Capa de dominio (`scripts/core`)
Responsabilidad: definir modelos, estados y reglas de negocio independientes de Godot.
- `AppEntry`: datos de un juego o aplicación
- `AppCategory`: categorías como Juegos, Programas, Favoritos
- `LauncherConfig`: configuración del launcher

### 2. Capa de interfaz (`scripts/ui`)
Responsabilidad: lógica de presentación y controladores de escena.
- `MainMenuController.gd`
- `LibraryViewController.gd`
- `DetailsPanelController.gd`

### 3. Capa de entrada (`scripts/input`)
Responsabilidad: mapear teclado y gamepad a acciones compartidas.
- `InputMap.gd`
- `NavigationInput.gd`
- `ActionBindings.gd`

### 4. Capa de plataforma (`scripts/platform`)
Responsabilidad: detectar el sistema operativo y aplicar detalles específicos.
- `PlatformDetector.gd`
- `PlatformLauncher.gd`
- `PlatformPaths.gd`

### 5. Capa de servicios (`scripts/services`)
Responsabilidad: leer la biblioteca, iniciar aplicaciones y acceder a datos externos.
- `LibraryService.gd`
- `AppLaunchService.gd`
- `ConfigService.gd`

## Carpetas del proyecto

- `assets/`: iconos, fuentes, sonidos, temas
- `scenes/`: escenas Godot principales
- `data/`: archivos JSON/TSV/TRES con definiciones de apps y juegos
- `docs/`: documentación de contexto para agentes y flujo de trabajo

## Guía paso a paso para los agentes

### Primer paso
1. Revisar `README.md` y `docs/AGENT_CONTEXT.md`.
2. No asumir otra información: estos archivos contienen el contexto inicial.

### Si necesitas añadir funcionalidades
1. Identificar la capa apropiada:
   - lógica de negocio -> `scripts/core`
   - UI y escenas -> `scripts/ui` / `scenes`
   - entradas -> `scripts/input`
   - plataforma -> `scripts/platform`
   - servicios / datos -> `scripts/services` / `data`
2. Mantener separadas las dependencias entre capas.
3. Documentar cambios importantes en `docs/AGENT_CONTEXT.md`.

### Si se lanza un nuevo prompt
Siempre incluir:
- el objetivo general del launcher
- el soporte de plataformas: macOS, Linux, Windows
- el soporte de entrada: teclado y gamepad
- la convención de carpetas actual

## Ejemplo de prompt ideal para agentes

> "Este proyecto es un launcher Godot multiplataforma. Usa la arquitectura de carpetas actual y agrega/ajusta el módulo en `scripts/platform` si es un cambio específico de SO, `scripts/input` si afecta controles, o `scripts/ui` si altera la interfaz. Documenta el cambio en `docs/AGENT_CONTEXT.md`."

## Recomendaciones iniciales

- Crear una escena principal en `scenes/launcher_main.tscn`.
- Añadir un archivo de configuración de entrada en Godot que enlace teclado y gamepad.
- Crear un modelo de biblioteca en `data/library.json` o `data/library.tres`.
- Mantener la lógica de apertura de aplicaciones dentro de `scripts/services/AppLaunchService.gd`.
