# Cómo probar el proyecto en Godot

## Abrir el proyecto

1. Abre Godot Engine.
2. Selecciona `Import` o `Open` y elige la carpeta del proyecto: `.../Documentos/UI-Games/launcher`.
3. Godot leerá `project.godot` y mostrará el proyecto.

## Cargar la escena principal

1. En el panel `Scene` (Escena), abre `res://scenes/launcher_main.tscn`.
2. Verás el árbol de nodos a la izquierda y la vista 2D en el centro.

## Navegación en el editor 2D

- Zoom: usa la rueda del ratón o el control de zoom en la esquina inferior derecha.
- Panorámica: mantén pulsado el botón central del ratón (o la tecla `Alt` + arrastrar) y mueve el ratón.
- Selección: haz clic en un nodo dentro del árbol de escenas o dentro de la vista.
- Inspector: a la derecha verás las propiedades del nodo seleccionado.

## Ejecutar la escena

- Para probar solo la escena actual: presiona `F6` o haz clic en el botón `Play Scene` (triángulo verde con una hoja).
- Para probar el proyecto completo: presiona `F5` o haz clic en `Play`.

## Configurar la escena principal como `Main Scene`

1. Ve a `Project` > `Project Settings...`.
2. En la pestaña `Application`, busca `Run` o `Main Scene`.
3. Selecciona `res://scenes/launcher_main.tscn`.
4. Cierra el diálogo y usa `F5` para ejecutar el proyecto.

## Probar controles

- Teclado: flechas arriba/abajo para navegar, `Enter` para lanzar.
- Mando: D-Pad para navegar, botón `A` para aceptar.

## Qué revisar cuando editas

- Si editas `scenes/launcher_main.tscn`, guarda la escena antes de ejecutar.
- Si editas scripts en `scripts/`, guarda el archivo y luego vuelve a ejecutar `F6`.
- Si cambias `data/library.json`, actualiza el contenido con rutas reales o entradas nuevas.

## Recomendaciones iniciales

- Empieza por abrir `scenes/launcher_main.tscn`.
- Cambia el texto y los ejemplos en `data/library.json`.
- Usa `Project > Project Settings > Input Map` si deseas ver o ajustar las acciones de entrada manualmente.
