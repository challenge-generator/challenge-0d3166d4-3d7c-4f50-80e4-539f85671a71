# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Implementación de vistas y animaciones en Flutter**.

| | |
|---|---|
| Tema | Técnicas básicas para implementación de vistas || animaciones |
| Nivel | advanced-l2 |
| Chapter | Móvil |
| Especialidad | Flutter |
| Stack | Dart 3.6 / Flutter 3.27 |
| Patron arquitectonico | MVVM con separación de capas (presentation, domain, data) |
| Tiempo estimado | 10 horas |

## Herramientas

- **Visual Studio Code**: Depura el componente con la run-config de VS Code (panel Run and Debug, .vscode/launch.json): pone breakpoints donde implementas el reto y arranca en modo debug.
- **iOS Simulator**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Android Emulator**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Dart**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **SDK Flutter**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Google Chrome**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Cupertino**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Receta del stack

Esqueleto obligatorio:

- `pubspec.yaml en la raiz`
- `lib/main.dart con runApp`
- `lib/domain con entidades y repositorios abstractos`
- `lib/data con las implementaciones y el cliente Dio`
- `lib/presentation con screens y blocs/notifiers`

Dependencias:

- provider 6.1.6

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `flutter pub get && flutter analyze` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `flutter pub get && flutter analyze` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Creación de una interfaz responsiva**: Interfaz de usuario que se adapta a portrait y landscape en diferentes densidades de pantalla.
- **Fase 2 — Implementación de animaciones**: Interfaz de usuario con una animación que se activa al cambiar de portrait a landscape.
- **Fase 3 — Interpretación de la programación declarativa**: Interfaz de usuario construida utilizando la programación declarativa en Flutter.
- **Fase 4 — Revisión y optimización**: Informe de optimización con métricas de rendimiento y ajustes realizados.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `lib/core/services/responsive_layout_service.dart` — La pieza p1 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/presentation/widgets/responsive_screen_widget.dart` — La pieza p2 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/core/services/animation_controller_service.dart` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/presentation/widgets/animated_responsive_screen_widget.dart` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/core/services/declarative_ui_builder.dart` — La pieza p5 (fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/data/clients/performance_logger.dart` — La pieza p6 (fase f4) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Creación de una interfaz responsiva | Cálculo de proporciones responsivas | `lib/core/services/responsive_layout_service.dart:ResponsiveLayoutService` | La interfaz se adapta correctamente a portrait y landscape en diferentes densidades de pantalla.; La interfaz maneja casos borde como dimensiones extremas de pantalla.; Los elementos de la interfaz mantienen proporciones adecuadas en todos los casos. | `test/acceptance/f1_test.dart` | `flutter test test/acceptance/f1_test.dart` |
| f1 — Creación de una interfaz responsiva | Implementación de widgets responsivos | `lib/presentation/widgets/responsive_screen_widget.dart:ResponsiveScreenWidget` | La interfaz se adapta correctamente a portrait y landscape en diferentes densidades de pantalla.; La interfaz maneja casos borde como dimensiones extremas de pantalla.; Los elementos de la interfaz mantienen proporciones adecuadas en todos los casos. | `test/acceptance/f1_test.dart` | `flutter test test/acceptance/f1_test.dart` |
| f2 — Implementación de animaciones | Control de animaciones con principios de timing y fluidez | `lib/core/services/animation_controller_service.dart:AnimationControllerService` | La animación se activa correctamente al cambiar de portrait a landscape.; La animación maneja casos de error como cambios bruscos de orientación.; La animación sigue principios de fluidez y timing adecuados. | `test/acceptance/f2_test.dart` | `flutter test test/acceptance/f2_test.dart` |
| f2 — Implementación de animaciones | Integración de animaciones en widgets responsivos | `lib/presentation/widgets/animated_responsive_screen_widget.dart:AnimatedResponsiveScreenWidget` | La animación se activa correctamente al cambiar de portrait a landscape.; La animación maneja casos de error como cambios bruscos de orientación.; La animación sigue principios de fluidez y timing adecuados. | `test/acceptance/f2_test.dart` | `flutter test test/acceptance/f2_test.dart` |
| f3 — Interpretación de la programación declarativa | Construcción de interfaces declarativas | `lib/core/services/declarative_ui_builder.dart:DeclarativeUIBuilder` | La interfaz está construida utilizando programación declarativa.; Los componentes reaccionan correctamente a cambios de estado.; La estructura declarativa maneja casos de borde como estados inválidos. | `test/acceptance/f3_test.dart` | `flutter test test/acceptance/f3_test.dart` |
| f4 — Revisión y optimización | Registro de métricas de rendimiento | `lib/data/clients/performance_logger.dart:PerformanceLogger` | La interfaz optimizada cumple con todos los casos de aceptación de fases anteriores.; Se documentan las métricas de rendimiento y los ajustes realizados. | `test/acceptance/f4_test.dart` | `flutter test test/acceptance/f4_test.dart` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Profundización en lo creación de interfaces responsivas y adaptativas según sea el caso, considerando casos borde para soporte a multiplataformas. | `test/acceptance/f1_test.dart` > Responsive layout fails gracefully when screen dimensions are extreme (e.g., 0x0) | Sin verificar |

## Lo que falta y tenes que completar

Referencias no verificadas para: .dart. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### 1. Referencias colgando (2)

Salieron de un analisis estatico del codigo que SI esta en el repo. Cada una rompe la compilacion:

- [ ] `test/acceptance/f3_test.dart` — `AppState.setOrientation`
      Se invoca `setOrientation` sobre `AppState`, pero esa clase no declara ese metodo. Agregalo con su implementacion real, o usa uno de los que si declara.
- [ ] `test/acceptance/f3_test.dart` — `AppState.setScreenSize`
      Se invoca `setScreenSize` sobre `AppState`, pero esa clase no declara ese metodo. Agregalo con su implementacion real, o usa uno de los que si declara.

### Presentes (17)

- `android/app/src/main/AndroidManifest.xml`
- `lib/main.dart`
- `pubspec.yaml`
- `analysis_options.yaml`
- `lib/core/models/app_state.dart`
- `lib/data/clients/logger_client.dart`
- `lib/core/services/responsive_layout_service.dart`
- `lib/presentation/widgets/responsive_screen_widget.dart`
- `lib/core/services/animation_controller_service.dart`
- `lib/presentation/widgets/animated_responsive_screen_widget.dart`
- `lib/core/services/declarative_ui_builder.dart`
- `lib/data/clients/performance_logger.dart`
- `test/acceptance/f1_test.dart`
- `test/acceptance/f2_test.dart`
- `test/acceptance/f3_test.dart`
- `test/acceptance/f4_test.dart`
- `TOOLING.md`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `lib/core/services` (presente)
- `lib/core/models` (presente)
- `lib/presentation/widgets` (presente)
- `lib/presentation/screens` (ausente)
- `lib/data/clients` (presente)

## Verificacion

```bash
flutter pub get && flutter analyze
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **MVVM con separación de capas (presentation, domain, data)**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Advanced L2
- Brecha que el reto ataca: - Ha realizado modificaciones necesarias para que las pantallas se vean y funcionen mejor - Revisa las pantallas para verificar que las medidas esten de acuerdo al diseño - Crea pantallas que sirven para portrait, landscape considerando los cambios en densidades de pantalla diferentes - Explica los principios de animación - Interpreta la programación declarativa

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
