# El Grimorio

Aventura gráfica en primera persona con elementos de rol: una historia de terror cósmico ambientada en los años veinte. Desarrollada en Godot 4.7 como Trabajo de Fin de Grado.

## El juego

Un investigador especializado en ocultismo encuentra un viejo grimorio en un desván. Poco después lo atacan y despierta encerrado en una mazmorra, sin sus pertenencias. Para escapar tendrá que explorar, resolver rompecabezas y recurrir a una magia que tiene un precio.

- **Verbo + objeto**: elige una acción (Examinar, Usar, Coger, Dar, Abrir, Cerrar, Empujar, Tirar de, Hablar con) y haz clic en un objeto del escenario o del inventario.
- **Hechizos**: se lanzan con «Usar» y gastan **esencia**. Solo se cobran si tienen efecto, para que no te quedes sin esencia por probar.
- **Humanidad**: algunas decisiones y la magia oscura la reducen, y el texto de la interfaz se corrompe a medida que la pierdes.
- **Inventario y combinaciones**: los objetos se pueden usar con el escenario o entre sí.
- **Dos niveles**: 7 ubicaciones y 9 vistas, con escenarios animados y ambiente sonoro propio.

## Descarga

Los ejecutables están en [Releases](https://github.com/fdv3/el-grimorio/releases/latest):

| Sistema | Archivo |
|---|---|
| macOS (Apple Silicon e Intel) | `el-grimorio-v1.0.0-macos.dmg` |
| Windows (x86_64, 64 bits) | `el-grimorio-v1.0.0-windows.zip` |

Los ejecutables no están firmados, así que el sistema avisará la primera vez:

- **macOS**: abre el `.dmg` y copia `El Grimorio.app` a la carpeta Aplicaciones. Si macOS lo bloquea, ve a **Ajustes del Sistema → Privacidad y seguridad** y pulsa **Abrir igualmente**.
- **Windows**: descomprime el `.zip` y ejecuta `El Grimorio.exe`. Si aparece SmartScreen, pulsa **Más información → Ejecutar de todas formas**.

## Controles

| Acción | Control |
|---|---|
| Elegir una acción y aplicarla | Clic en el verbo y después en el objeto |
| Ir a un lugar | Norte de la rosa de los vientos y clic en el destino |
| Volver a la vista anterior | Sur de la rosa de los vientos |
| Pausa (opciones y salir al menú) | Espacio o P |
| Cerrar una página o la pausa | Esc o clic fuera |
| Saltar la cinemática | Clic izquierdo, Esc, Espacio o P |

El juego arranca a pantalla completa. Desde **Opciones** (en el menú principal o en la pausa) puedes cambiar a ventana y elegir el idioma.

## Ejecutar desde el código

1. Instala [Godot 4.7](https://godotengine.org/download/) (versión estándar; no hace falta la de .NET).
2. Clona el repositorio y abre `project.godot` desde el gestor de proyectos de Godot.
3. Pulsa **Ejecutar proyecto** (F5). La escena principal es el menú.

## Tecnología

- **Motor**: Godot 4.7 con GDScript y el renderizador GL Compatibility.
- **Resolución**: pixel art a 640 × 360, escalado por múltiplos enteros; en pantallas que no son 16:9 se amplía el escenario en lugar de mostrar bandas negras.
- **Arquitectura**: escenas autocontenidas organizadas por funcionalidad y comunicadas por señales. Gestores separados para la interacción, las acciones y la navegación.
- **Localización**: textos base en inglés y traducción al español con `gettext` (`localization/es.po`).

## Estructura

```
main/          Escena principal, que une los sistemas
actions/       Reglas de las acciones del jugador
interaction/   Objetos interactivos, puertas y cerraduras
navigation/    Cambio entre vistas y ubicaciones
characters/    Personaje, esencia y humanidad
inventory/     Inventario
items/         Objetos, hechizos y sus datos
locations/     Ubicaciones y vistas del juego
effects/       Efectos visuales y sonoros de los hechizos
ui/            Menús, barra de acciones, inventario y HUD
display/       Escalado de pantalla y cursor
globals/       Constantes y ajustes guardados
assets/        Fuentes e imágenes comunes
localization/  Traducciones
```

## Autor

Fernando David Vicente Márquez. Trabajo de Fin de Grado del Grado en Ingeniería Informática, área de Videojuegos, Universitat Oberta de Catalunya (UOC), 2026.

## Licencia

Todos los derechos reservados. El código y los recursos se publican para su consulta, pero no se permite reutilizarlos sin autorización.

Hecho con [Godot Engine](https://godotengine.org), distribuido bajo la [licencia MIT](https://godotengine.org/license).
