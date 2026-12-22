# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `lib/core/services/responsive_layout_service.dart` — La pieza p1 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/presentation/widgets/responsive_screen_widget.dart` — La pieza p2 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/core/services/animation_controller_service.dart` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/presentation/widgets/animated_responsive_screen_widget.dart` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/core/services/declarative_ui_builder.dart` — La pieza p5 (fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/data/clients/performance_logger.dart` — La pieza p6 (fase f4) vive aqui: este archivo es su unico dueno (blueprint v2).

## Herramientas

- **Visual Studio Code**: Depura el componente con la run-config de VS Code (panel Run and Debug, .vscode/launch.json): pone breakpoints donde implementas el reto y arranca en modo debug.
- **iOS Simulator**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Android Emulator**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Dart**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **SDK Flutter**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Google Chrome**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Cupertino**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Lo que le falta a este proyecto

Esto NO lo tenes que adivinar: salio de comparar el proyecto contra la arquitectura declarada del reto y de un analisis estatico del codigo. Completalo TODO.

### Referencias colgando en el codigo que si esta

Cada una rompe la compilacion:

- `test/acceptance/f3_test.dart` — `AppState.setOrientation`: Se invoca `setOrientation` sobre `AppState`, pero esa clase no declara ese metodo. Agregalo con su implementacion real, o usa uno de los que si declara.
- `test/acceptance/f3_test.dart` — `AppState.setScreenSize`: Se invoca `setScreenSize` sobre `AppState`, pero esa clase no declara ese metodo. Agregalo con su implementacion real, o usa uno de los que si declara.

### Referencias no verificadas

Referencias no verificadas para: .dart. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
flutter pub get && flutter analyze
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Advanced L2

### Brecha de conocimiento
- Ha realizado modificaciones necesarias para que las pantallas se vean y funcionen mejor - Revisa las pantallas para verificar que las medidas esten de acuerdo al diseño - Crea pantallas que sirven para portrait, landscape considerando los cambios en densidades de pantalla diferentes - Explica los principios de animación - Interpreta la programación declarativa

### Reto
- Tema: Técnicas básicas para implementación de vistas || animaciones
- Seniority: advanced-l2
- Tipo: practical
- Título: Implementación de vistas y animaciones en Flutter
- Tiempo estimado: 10 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Creación de una interfaz responsiva — objetivo: Desarrollar una interfaz que se adapte a diferentes orientaciones y densidades de pantalla. — entregable (NO resolver): Interfaz de usuario que se adapta a portrait y landscape en diferentes densidades de pantalla.
- Fase 2: Implementación de animaciones — objetivo: Aplicar principios de animación en la interfaz de usuario. — entregable (NO resolver): Interfaz de usuario con una animación que se activa al cambiar de portrait a landscape.
- Fase 3: Interpretación de la programación declarativa — objetivo: Comprender y aplicar la programación declarativa en Flutter. — entregable (NO resolver): Interfaz de usuario construida utilizando la programación declarativa en Flutter.
- Fase 4: Revisión y optimización — objetivo: Revisar y optimizar la interfaz de usuario creada. — entregable (NO resolver): Informe de optimización con métricas de rendimiento y ajustes realizados.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: android/app/src/main/AndroidManifest.xml ===
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.example.app">

    <application
        android:name="io.flutter.app.FlutterApplication"
        android:label="App"
        android:icon="@mipmap/ic_launcher">

        <activity
            android:name=".MainActivity"
            android:launchMode="singleTop"
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">

            <meta-data
                android:name="io.flutter.embedding.android.NormalTheme"
                android:resource="@style/NormalTheme" />

            <meta-data
                android:name="io.flutter.embedding.android.SplashScreenDrawable"
                android:resource="@drawable/launch_background" />

            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>

        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>
</manifest>

// === ARCHIVO: lib/main.dart ===
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/models/app_state.dart';
import 'core/services/responsive_layout_service.dart';
import 'core/services/animation_controller_service.dart';
import 'core/services/declarative_ui_builder.dart';
import 'presentation/widgets/responsive_screen_widget.dart';
import 'presentation/widgets/animated_responsive_screen_widget.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
        Provider(create: (_) => ResponsiveLayoutService()),
        Provider(create: (_) => AnimationControllerService()),
        Provider(create: (_) => DeclarativeUIBuilder()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AnimatedResponsiveScreenWidget(),
    );
  }
}

// === ARCHIVO: pubspec.yaml ===
# Developed with vscode
name: reto
description: Reto de aprendizaje.
publish_to: none
version: 1.0.0+1

environment:
  sdk: ">=3.12.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  provider: 6.1.6

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true

// === ARCHIVO: analysis_options.yaml ===
analyzer:
  exclude:
    - _pendiente/**

// === ARCHIVO: lib/core/models/app_state.dart ===
import 'package:flutter/material.dart';

/// Modelo de estado global de la aplicación.
/// Contiene información sobre la orientación actual, el tamaño de la pantalla
/// y otros estados relevantes para la UI responsiva y animaciones.
class AppState with ChangeNotifier {
  Orientation _orientation = Orientation.portrait;
  Size _screenSize = Size.zero;
  bool _isAnimationActive = false;
  double _animationProgress = 0.0;

  /// Orientación actual de la pantalla (portrait/landscape).
  Orientation get orientation => _orientation;

  /// Tamaño actual de la pantalla.
  Size get screenSize => _screenSize;

  /// Indica si una animación está activa.
  bool get isAnimationActive => _isAnimationActive;

  /// Progreso de la animación actual (0.0 a 1.0).
  double get animationProgress => _animationProgress;

  /// Actualiza la orientación y notifica a los listeners.
  void updateOrientation(Orientation newOrientation) {
    if (_orientation != newOrientation) {
      _orientation = newOrientation;
      _isAnimationActive = true;
      notifyListeners();
    }
  }

  /// Actualiza el tamaño de la pantalla y notifica a los listeners.
  void updateScreenSize(Size newSize) {
    if (_screenSize != newSize) {
      _screenSize = newSize;
      notifyListeners();
    }
  }

  /// Actualiza el progreso de la animación y notifica a los listeners.
  void updateAnimationProgress(double progress) {
    _animationProgress = progress.clamp(0.0, 1.0);
    notifyListeners();
  }

  /// Finaliza la animación y notifica a los listeners.
  void finishAnimation() {
    _isAnimationActive = false;
    notifyListeners();
  }
}

// === ARCHIVO: lib/data/clients/logger_client.dart ===
/// Contrato abstracto para el cliente de logging.
/// Las implementaciones concretas deben proveer métodos para registrar
/// mensajes de diferentes niveles de severidad.
abstract class LoggerClient {
  /// Registra un mensaje de nivel DEBUG.
  void debug(String message, {Map<String, dynamic>? context});

  /// Registra un mensaje de nivel INFO.
  void info(String message, {Map<String, dynamic>? context});

  /// Registra un mensaje de nivel WARNING.
  void warning(String message, {Map<String, dynamic>? context});

  /// Registra un mensaje de nivel ERROR.
  void error(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace});

  /// Registra un mensaje de nivel FATAL.
  void fatal(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace});
}

/// Extensión para facilitar el logging de eventos de UI.
extension LoggerClientUIExtension on LoggerClient {
  /// Registra un cambio de orientación.
  void logOrientationChange(Orientation orientation) {
    info('Orientation changed to ${orientation.name}');
  }

  /// Registra un cambio en el tamaño de la pantalla.
  void logScreenSizeChange(Size size) {
    info('Screen size changed to ${size.width}x${size.height}');
  }

  /// Registra el inicio de una animación.
  void logAnimationStart(String animationName) {
    info('Animation started: $animationName');
  }

  /// Registra el fin de una animación.
  void logAnimationEnd(String animationName) {
    info('Animation completed: $animationName');
  }

  /// Registra un error en la UI.
  void logUIError(String message, {Object? error, StackTrace? stackTrace}) {
    error(message, error: error, stackTrace: stackTrace);
  }
}

// === ARCHIVO: lib/core/services/responsive_layout_service.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/material.dart';

class ScreenData {
  final Size size;
  final double devicePixelRatio;
  final Orientation orientation;

  ScreenData({
    required this.size,
    required this.devicePixelRatio,
    required this.orientation,
  });

  factory ScreenData.fromContext(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return ScreenData(
      size: mediaQuery.size,
      devicePixelRatio: mediaQuery.devicePixelRatio,
      orientation: mediaQuery.orientation,
    );
  }

  bool get isPortrait => orientation == Orientation.portrait;
  bool get isLandscape => orientation == Orientation.landscape;
  bool get isHighDensity => devicePixelRatio >= 3.0;
  bool get isLowDensity => devicePixelRatio <= 1.0;
  bool get hasExtremeDimensions => size.width == 0 || size.height == 0;
}

class ResponsiveLayoutService {
  static const double defaultAspectRatio = 1.0;
  static const double portraitAspectRatio = 0.5;
  static const double landscapeAspectRatio = 2.0;
  static const double highDensityScaleFactor = 0.8;
  static const double lowDensityScaleFactor = 1.2;

  double calculateAspectRatio(BuildContext context) {
    throw UnimplementedError('TODO(reto): calculateAspectRatio');
  }

  Orientation getOrientation(BuildContext context) {
    throw UnimplementedError('TODO(reto): getOrientation');
  }

  bool isPortraitMode(BuildContext context) {
    throw UnimplementedError('TODO(reto): isPortraitMode');
  }

  bool isLandscapeMode(BuildContext context) {
    throw UnimplementedError('TODO(reto): isLandscapeMode');
  }

  double getScaledSize(BuildContext context, double baseWidth, double baseHeight) {
    throw UnimplementedError('TODO(reto): getScaledSize');
  }

  Size getResponsiveContainerSize(BuildContext context, {double multiplier = 1.0}) {
    throw UnimplementedError('TODO(reto): getResponsiveContainerSize');
  }
}

// === ARCHIVO: lib/presentation/widgets/responsive_screen_widget.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/material.dart';
import '../../core/services/responsive_layout_service.dart';

class ResponsiveScreenWidget extends StatelessWidget {
  final ResponsiveLayoutService? layoutService;

  const ResponsiveScreenWidget({
    super.key,
    this.layoutService,
  });

  @override
  Widget build(BuildContext context) {
    throw UnimplementedError('TODO(reto): build');
  }

  Color _getBackgroundColor(Orientation orientation) {
    throw UnimplementedError('TODO(reto): _getBackgroundColor');
  }

  Widget _buildOrientationIndicator(Orientation orientation) {
    throw UnimplementedError('TODO(reto): _buildOrientationIndicator');
  }

  Widget _buildAspectRatioDisplay(double aspectRatio) {
    throw UnimplementedError('TODO(reto): _buildAspectRatioDisplay');
  }

  Widget _buildResponsiveContainer(double aspectRatio, BoxConstraints constraints) {
    throw UnimplementedError('TODO(reto): _buildResponsiveContainer');
  }
}

// === ARCHIVO: lib/core/services/animation_controller_service.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class AnimationControllerService {
  static const Duration defaultDuration = Duration(milliseconds: 300);
  static const Curve defaultCurve = Curves.easeInOut;

  final List<AnimationController> _activeControllers = [];

  AnimationController createController(TickerProvider vsync, {
    Duration? duration,
    Curve? curve,
  }) {
    throw UnimplementedError('TODO(reto): createController');
  }

  void _handleAnimationStatus(AnimationController controller, AnimationStatus status) {
    throw UnimplementedError('TODO(reto): _handleAnimationStatus');
  }

  void disposeController(AnimationController controller) {
    throw UnimplementedError('TODO(reto): disposeController');
  }

  void disposeAllControllers() {
    throw UnimplementedError('TODO(reto): disposeAllControllers');
  }

  bool isAnimating(AnimationController controller) {
    return controller.isAnimating;
  }

  void pauseController(AnimationController controller) {
    throw UnimplementedError('TODO(reto): pauseController');
  }

  void resumeController(AnimationController controller) {
    throw UnimplementedError('TODO(reto): resumeController');
  }

  void resetController(AnimationController controller) {
    throw UnimplementedError('TODO(reto): resetController');
  }

  void handleOrientationChange(AnimationController controller) {
    throw UnimplementedError('TODO(reto): handleOrientationChange');
  }

  Animation<double> createCurvedAnimation(
    AnimationController controller, {
    Curve? forwardCurve,
    Curve? reverseCurve,
  }) {
    throw UnimplementedError('TODO(reto): createCurvedAnimation');
  }

  int get activeControllerCount => _activeControllers.length;
}

// === ARCHIVO: lib/presentation/widgets/animated_responsive_screen_widget.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/animation_controller_service.dart';
import '../../core/services/responsive_layout_service.dart';

class AnimatedResponsiveScreenWidget extends StatefulWidget {
  final AnimationControllerService? animationService;
  final ResponsiveLayoutService? layoutService;

  const AnimatedResponsiveScreenWidget({
    super.key,
    this.animationService,
    this.layoutService,
  });

  @override
  State<AnimatedResponsiveScreenWidget> createState() =>
      _AnimatedResponsiveScreenWidgetState();
}

class _AnimatedResponsiveScreenWidgetState
    extends State<AnimatedResponsiveScreenWidget>
    with SingleTickerProviderStateMixin {
  late AnimationControllerService _animationService;
  late ResponsiveLayoutService _layoutService;
  AnimationController? _animationController;
  Animation<double>? _fadeAnimation;
  Animation<Offset>? _slideAnimation;
  Orientation? _previousOrientation;
  bool _hasError = false;
  String? _errorMessage;

  @override
  void initState() {
    throw UnimplementedError('TODO(reto): initState');
  }

  void _initializeServices() {
    throw UnimplementedError('TODO(reto): _initializeServices');
  }

  void _initializeAnimation() {
    throw UnimplementedError('TODO(reto): _initializeAnimation');
  }

  void _handleAnimationError(dynamic error) {
    throw UnimplementedError('TODO(reto): _handleAnimationError');
  }

  @override
  void didChangeDependencies() {
    throw UnimplementedError('TODO(reto): didChangeDependencies');
  }

  void _checkOrientationChange() {
    throw UnimplementedError('TODO(reto): _checkOrientationChange');
  }

  void _handleOrientationChange(Orientation newOrientation) {
    throw UnimplementedError('TODO(reto): _handleOrientationChange');
  }

  @override
  void dispose() {
    throw UnimplementedError('TODO(reto): dispose');
  }

  @override
  Widget build(BuildContext context) {
    throw UnimplementedError('TODO(reto): build');
  }

  Widget _buildContent(BuildContext context) {
    throw UnimplementedError('TODO(reto): _buildContent');
  }

  Widget _buildOrientationIndicator(Orientation orientation) {
    throw UnimplementedError('TODO(reto): _buildOrientationIndicator');
  }

  Widget _buildAspectRatioDisplay(double aspectRatio) {
    throw UnimplementedError('TODO(reto): _buildAspectRatioDisplay');
  }

  Widget _buildResponsiveContainer(double aspectRatio, BuildContext context) {
    throw UnimplementedError('TODO(reto): _buildResponsiveContainer');
  }

  Widget _buildErrorWidget() {
    throw UnimplementedError('TODO(reto): _buildErrorWidget');
  }

  void _retryAnimation() {
    throw UnimplementedError('TODO(reto): _retryAnimation');
  }
}

// === ARCHIVO: lib/core/services/declarative_ui_builder.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/material.dart';
import '../models/app_state.dart';

class DeclarativeUIBuilder {
  Widget buildFromState(AppState state) {
    throw UnimplementedError('TODO(reto): buildFromState');
  }

  Widget _buildUIFromState(AppState state) {
    throw UnimplementedError('TODO(reto): _buildUIFromState');
  }

  List<Color> _getGradientColors(AppState state) {
    throw UnimplementedError('TODO(reto): _getGradientColors');
  }

  Widget _buildContent(AppState state, bool isLandscape) {
    throw UnimplementedError('TODO(reto): _buildContent');
  }

  Widget _buildOrientationIndicator(Orientation orientation) {
    throw UnimplementedError('TODO(reto): _buildOrientationIndicator');
  }

  Widget _buildScreenInfo(AppState state, bool isLandscape) {
    throw UnimplementedError('TODO(reto): _buildScreenInfo');
  }

  double _calculateAspectRatio(Size size) {
    throw UnimplementedError('TODO(reto): _calculateAspectRatio');
  }

  Widget _buildAnimationIndicator(double progress) {
    throw UnimplementedError('TODO(reto): _buildAnimationIndicator');
  }

  Widget _buildErrorState() {
    throw UnimplementedError('TODO(reto): _buildErrorState');
  }
}

// === ARCHIVO: lib/data/clients/performance_logger.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/foundation.dart';
import 'logger_client.dart';

class PerformanceLogger {
  final LoggerClient _loggerClient;

  PerformanceLogger(this._loggerClient);

  void logRenderTime(String widgetName, Duration duration) {
    throw UnimplementedError('TODO(reto): logRenderTime');
  }

  void logFrameDrop(Duration frameTime) {
    throw UnimplementedError('TODO(reto): logFrameDrop');
  }

  void logMemoryUsage(int usedBytes, int totalBytes) {
    throw UnimplementedError('TODO(reto): logMemoryUsage');
  }

  void logLayoutPass(String widgetName, int widgetCount) {
    throw UnimplementedError('TODO(reto): logLayoutPass');
  }

  void logPaintPass(String widgetName, int paintedWidgets) {
    throw UnimplementedError('TODO(reto): logPaintPass');
  }

  void logBuildPass(String widgetName, Duration buildTime) {
    throw UnimplementedError('TODO(reto): logBuildPass');
  }

  void logPerformanceMetric(String metricName, double value, String unit) {
    throw UnimplementedError('TODO(reto): logPerformanceMetric');
  }

  void logError(String widgetName, String errorMessage) {
    throw UnimplementedError('TODO(reto): logError');
  }

  void logInfo(String message) {
    throw UnimplementedError('TODO(reto): logInfo');
  }

  void logDebug(String message) {
    throw UnimplementedError('TODO(reto): logDebug');
  }

  void logWarning(String message) {
    throw UnimplementedError('TODO(reto): logWarning');
  }
}

// === ARCHIVO: test/acceptance/f1_test.dart ===
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import '../../lib/core/services/responsive_layout_service.dart';
import '../../lib/presentation/widgets/responsive_screen_widget.dart';

class MockScreenData {
  final Size size;
  final double devicePixelRatio;
  final Orientation orientation;

  MockScreenData({
    required this.size,
    required this.devicePixelRatio,
    required this.orientation,
  });
}

class FakeBuildContext implements BuildContext {
  final MockScreenData mockScreenData;

  FakeBuildContext(this.mockScreenData);

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #mediaQuery) {
      return _FakeMediaQueryData(
        size: mockScreenData.size,
        devicePixelRatio: mockScreenData.devicePixelRatio,
        orientation: mockScreenData.orientation,
      );
    }
    return super.noSuchMethod(invocation);
  }
}

class _FakeMediaQueryData implements MediaQueryData {
  final Size size;
  final double devicePixelRatio;
  final Orientation orientation;

  _FakeMediaQueryData({
    required this.size,
    required this.devicePixelRatio,
    required this.orientation,
  });

  @override
  Size get size => this.size;

  @override
  double get devicePixelRatio => this.devicePixelRatio;

  @override
  Orientation get orientation => this.orientation;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class MockResponsiveLayoutService implements ResponsiveLayoutService {
  double? mockAspectRatio;
  Orientation? mockOrientation;

  @override
  double calculateAspectRatio(BuildContext context) {
    return mockAspectRatio ?? 1.0;
  }

  @override
  Orientation getOrientation(BuildContext context) {
    return mockOrientation ?? Orientation.portrait;
  }
}

void main() {
  group('ResponsiveLayoutService - f1 acceptance tests', () {
    test('Responsive layout adapts to portrait mode', () {
      final service = ResponsiveLayoutService();
      final context = FakeBuildContext(MockScreenData(
        size: const Size(400, 800),
        devicePixelRatio: 2.0,
        orientation: Orientation.portrait,
      ));

      final aspectRatio = service.calculateAspectRatio(context);

      expect(aspectRatio, greaterThan(0));
      expect(aspectRatio, lessThanOrEqualTo(1.0));
    });

    test('Responsive layout adapts to landscape mode', () {
      final service = ResponsiveLayoutService();
      final context = FakeBuildContext(MockScreenData(
        size: const Size(800, 400),
        devicePixelRatio: 2.0,
        orientation: Orientation.landscape,
      ));

      final aspectRatio = service.calculateAspectRatio(context);

      expect(aspectRatio, greaterThan(0));
      expect(aspectRatio, greaterThanOrEqualTo(1.0));
    });

    test('Responsive layout fails gracefully when screen dimensions are extreme (e.g., 0x0)', () {
      final service = ResponsiveLayoutService();
      final context = FakeBuildContext(MockScreenData(
        size: const Size(0, 0),
        devicePixelRatio: 2.0,
        orientation: Orientation.portrait,
      ));

      final aspectRatio = service.calculateAspectRatio(context);

      expect(aspectRatio, equals(1.0));
    });

    test('Responsive layout handles high-density screens', () {
      final service = ResponsiveLayoutService();
      final context = FakeBuildContext(MockScreenData(
        size: const Size(1920, 1080),
        devicePixelRatio: 4.0,
        orientation: Orientation.landscape,
      ));

      final aspectRatio = service.calculateAspectRatio(context);

      expect(aspectRatio, greaterThan(0));
      expect(aspectRatio, lessThanOrEqualTo(2.0));
    });

    test('Responsive layout handles low-density screens', () {
      final service = ResponsiveLayoutService();
      final context = FakeBuildContext(MockScreenData(
        size: const Size(240, 320),
        devicePixelRatio: 0.75,
        orientation: Orientation.portrait,
      ));

      final aspectRatio = service.calculateAspectRatio(context);

      expect(aspectRatio, greaterThan(0));
      expect(aspectRatio, lessThanOrEqualTo(1.0));
    });
  });

  group('ResponsiveScreenWidget - f1 acceptance tests', () {
    test('Widget renders correctly in portrait mode', () {
      final mockService = MockResponsiveLayoutService();
      mockService.mockAspectRatio = 0.5;
      mockService.mockOrientation = Orientation.portrait;

      final widget = ResponsiveScreenWidget(
        layoutService: mockService,
      );

      final tester = WidgetTesterHelper.createTestableWidget(widget);

      expect(find.byType(ResponsiveScreenWidget), findsOneWidget);
    });

    test('Widget renders correctly in landscape mode', () {
      final mockService = MockResponsiveLayoutService();
      mockService.mockAspectRatio = 2.0;
      mockService.mockOrientation = Orientation.landscape;

      final widget = ResponsiveScreenWidget(
        layoutService: mockService,
      );

      final tester = WidgetTesterHelper.createTestableWidget(widget);

      expect(find.byType(ResponsiveScreenWidget), findsOneWidget);
    });

    test('Widget handles orientation change', () {
      final mockService = MockResponsiveLayoutService();
      mockService.mockAspectRatio = 1.0;
      mockService.mockOrientation = Orientation.portrait;

      final widget = ResponsiveScreenWidget(
        layoutService: mockService,
      );

      final tester = WidgetTesterHelper.createTestableWidget(widget);

      expect(find.byType(ResponsiveScreenWidget), findsOneWidget);

      mockService.mockOrientation = Orientation.landscape;
      mockService.mockAspectRatio = 2.0;

      tester.binding.window.physicalSizeTestValue = const Size(800, 400);
      tester.binding.window.devicePixelRatioTestValue = 2.0;

      tester.pump();

      expect(find.byType(ResponsiveScreenWidget), findsOneWidget);
    });
  });
}

class WidgetTesterHelper {
  static WidgetTester createTestableWidget(Widget widget) {
    return WidgetTester(
      binding: TestWidgetsFlutterBinding.ensureInitialized(),
    )..buildWidget(
      MaterialApp(
        home: Scaffold(body: widget),
      ),
    );
  }
}

// === ARCHIVO: test/acceptance/f2_test.dart ===
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:reto/core/services/animation_controller_service.dart';
import 'package:reto/core/services/responsive_layout_service.dart';
import 'package:reto/presentation/widgets/animated_responsive_screen_widget.dart';
import 'package:reto/presentation/widgets/responsive_screen_widget.dart';

class MockTickerProvider implements TickerProvider {
  final List<Ticker> _tickers = [];

  @override
  Ticker createTicker(TickerCallback onTick) {
    final ticker = Ticker(onTick);
    _tickers.add(ticker);
    return ticker;
  }

  void disposeAll() {
    for (final ticker in _tickers) {
      ticker.dispose();
    }
    _tickers.clear();
  }
}

class MockAnimationControllerService implements AnimationControllerService {
  bool controllerCreated = false;
  bool controllerDisposed = false;
  Duration? lastDuration;
  Curve? lastCurve;
  int createCount = 0;
  int disposeCount = 0;

  @override
  AnimationController createController(TickerProvider vsync) {
    createCount++;
    controllerCreated = true;
    final controller = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 300),
    );
    lastDuration = controller.duration;
    return controller;
  }

  @override
  void disposeController(AnimationController controller) {
    disposeCount++;
    controllerDisposed = true;
    controller.dispose();
  }
}

class MockResponsiveLayoutService implements ResponsiveLayoutService {
  @override
  double calculateAspectRatio(BuildContext context) {
    return 16 / 9;
  }

  @override
  Orientation getOrientation(BuildContext context) {
    return Orientation.landscape;
  }

  @override
  bool isPortraitMode(BuildContext context) {
    return false;
  }

  @override
  bool isLandscapeMode(BuildContext context) {
    return true;
  }

  @override
  double getScaledSize(BuildContext context, double baseWidth, double baseHeight) {
    return baseWidth * 1.5;
  }

  @override
  Size getResponsiveContainerSize(BuildContext context) {
    return const Size(400, 300);
  }
}

class FakeBuildContext implements BuildContext {
  final MockScreenData mockScreenData;

  FakeBuildContext(this.mockScreenData);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class MockScreenData {
  final Size size;
  final double devicePixelRatio;
  final Orientation orientation;

  MockScreenData({
    this.size = const Size(800, 600),
    this.devicePixelRatio = 2.0,
    this.orientation = Orientation.landscape,
  });
}

class _FakeMediaQueryData implements MediaQueryData {
  final Size size;
  final double devicePixelRatio;
  final Orientation orientation;

  _FakeMediaQueryData({
    this.size = const Size(800, 600),
    this.devicePixelRatio = 2.0,
    this.orientation = Orientation.landscape,
  });

  @override
  Size get size => this.size;

  @override
  double get devicePixelRatio => this.devicePixelRatio;

  @override
  Orientation get orientation => this.orientation;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('AnimationControllerService - f2 acceptance tests', () {
    test('Animation starts correctly on orientation change', () {
      final mockTickerProvider = MockTickerProvider();
      final service = AnimationControllerService();

      final controller = service.createController(mockTickerProvider);

      expect(controller, isNotNull);
      expect(controller.duration, isNotNull);
      expect(mockTickerProvider._tickers.isNotEmpty, isTrue);

      service.disposeController(controller);
      mockTickerProvider.disposeAll();
    });

    test('Animation handles abrupt orientation changes', () {
      final mockTickerProvider = MockTickerProvider();
      final service = AnimationControllerService();

      final controller1 = service.createController(mockTickerProvider);
      service.disposeController(controller1);

      final controller2 = service.createController(mockTickerProvider);
      expect(controller2, isNotNull);

      service.disposeController(controller2);
      mockTickerProvider.disposeAll();
    });

    test('Animation follows easing principles', () {
      final mockTickerProvider = MockTickerProvider();
      final service = AnimationControllerService();

      final controller = service.createController(mockTickerProvider);

      expect(controller.duration, isNotNull);
      expect(controller.duration!.inMilliseconds, greaterThan(0));

      service.disposeController(controller);
      mockTickerProvider.disposeAll();
    });

    test('Animation controller disposes correctly', () {
      final mockTickerProvider = MockTickerProvider();
      final service = AnimationControllerService();

      final controller = service.createController(mockTickerProvider);
      final ticker = mockTickerProvider._tickers.first;

      service.disposeController(controller);

      expect(ticker.isActive, isFalse);
      mockTickerProvider.disposeAll();
    });
  });

  group('AnimatedResponsiveScreenWidget - f2 acceptance tests', () {
    test('Widget animates correctly on orientation change', () {
      final mockAnimationService = MockAnimationControllerService();
      final mockResponsiveService = MockResponsiveLayoutService();

      final widget = AnimatedResponsiveScreenWidget(
        animationService: mockAnimationService,
        layoutService: mockResponsiveService,
      );

      final testWidget = MaterialApp(
        home: ChangeNotifierProvider<ResponsiveLayoutService>.value(
          value: mockResponsiveService,
          child: widget,
        ),
      );

      final tester = WidgetTesterHelper.createTestableWidget(testWidget);

      expect(find.byType(AnimatedResponsiveScreenWidget), findsOneWidget);
    });

    test('Widget handles animation errors gracefully', () {
      final mockAnimationService = MockAnimationControllerService();
      final mockResponsiveService = MockResponsiveLayoutService();

      final widget = AnimatedResponsiveScreenWidget(
        animationService: mockAnimationService,
        layoutService: mockResponsiveService,
      );

      final testWidget = MaterialApp(
        home: ChangeNotifierProvider<ResponsiveLayoutService>.value(
          value: mockResponsiveService,
          child: widget,
        ),
      );

      final tester = WidgetTesterHelper.createTestableWidget(testWidget);

      expect(tester.takeException(), isNull);
    });
  });
}

class WidgetTesterHelper {
  static WidgetTester createTestableWidget(Widget widget) {
    return WidgetTester(
      builder: (tester) => TestApp(widget: widget),
    );
  }
}

class TestApp extends StatelessWidget {
  final Widget widget;

  const TestApp({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: widget),
    );
  }
}

// === ARCHIVO: test/acceptance/f3_test.dart ===
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:reto/core/models/app_state.dart';
import 'package:reto/core/services/declarative_ui_builder.dart';

class MockAppState extends AppState {
  MockAppState({
    Orientation orientation = Orientation.portrait,
    Size screenSize = const Size(400, 800),
    bool isAnimationActive = false,
    double animationProgress = 0.0,
  }) : super() {
    _orientation = orientation;
    _screenSize = screenSize;
    _isAnimationActive = isAnimationActive;
    _animationProgress = animationProgress;
  }

  void setOrientation(Orientation orientation) {
    _orientation = orientation;
    notifyListeners();
  }

  void setScreenSize(Size size) {
    _screenSize = size;
    notifyListeners();
  }

  void setAnimationActive(bool active) {
    _isAnimationActive = active;
    notifyListeners();
  }

  void setAnimationProgress(double progress) {
    _animationProgress = progress;
    notifyListeners();
  }
}

class FakeBuildContext implements BuildContext {
  final Size mediaSize;
  final Orientation mediaOrientation;

  FakeBuildContext({
    this.mediaSize = const Size(400, 800),
    this.mediaOrientation = Orientation.portrait,
  });

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class FakeMediaQueryData implements MediaQueryData {
  final Size size;
  final Orientation orientation;

  FakeMediaQueryData({
    this.size = const Size(400, 800),
    this.orientation = Orientation.portrait,
  });

  @override
  Size get size => size;

  @override
  Orientation get orientation => orientation;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget buildTestableWidget(Widget child, AppState appState) {
  return MaterialApp(
    home: ChangeNotifierProvider<AppState>.value(
      value: appState,
      child: child,
    ),
  );
}

void main() {
  group('DeclarativeUIBuilder - f3 acceptance tests', () {
    test('UI updates correctly on state change', () {
      final appState = MockAppState(
        orientation: Orientation.portrait,
        screenSize: const Size(400, 800),
        isAnimationActive: false,
        animationProgress: 0.0,
      );

      final builder = DeclarativeUIBuilder();
      final initialWidget = builder.buildFromState(appState);
      final initialContainer = initialWidget as Container;

      appState.setOrientation(Orientation.landscape);
      appState.setScreenSize(const Size(800, 400));

      final updatedWidget = builder.buildFromState(appState);
      final updatedContainer = updatedWidget as Container;

      expect(initialContainer.constraints?.maxWidth, isNot(equals(updatedContainer.constraints?.maxWidth)));
    });

    test('UI handles invalid state gracefully', () {
      final appState = MockAppState(
        orientation: Orientation.portrait,
        screenSize: Size.zero,
        isAnimationActive: false,
        animationProgress: 0.0,
      );

      final builder = DeclarativeUIBuilder();
      final widget = builder.buildFromState(appState);

      expect(widget, isA<Widget>());
      expect(tester, isNotNull);
    });

    test('UI reacts to orientation changes declaratively', () {
      final portraitState = MockAppState(
        orientation: Orientation.portrait,
        screenSize: const Size(400, 800),
        isAnimationActive: true,
        animationProgress: 0.5,
      );

      final landscapeState = MockAppState(
        orientation: Orientation.landscape,
        screenSize: const Size(800, 400),
        isAnimationActive: true,
        animationProgress: 0.5,
      );

      final builder = DeclarativeUIBuilder();
      final portraitWidget = builder.buildFromState(portraitState);
      final landscapeWidget = builder.buildFromState(landscapeState);

      expect(portraitWidget, isA<Widget>());
      expect(landscapeWidget, isA<Widget>());
      expect(portraitWidget, isNot(equals(landscapeWidget)));
    });
  });
}

// === ARCHIVO: test/acceptance/f4_test.dart ===
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reto/data/clients/performance_logger.dart';
import 'package:reto/data/clients/logger_client.dart';

class MockLoggerClient implements LoggerClient {
  String? lastMessage;
  String? lastLevel;
  bool shouldThrow = false;
  Exception? thrownException;

  @override
  void debug(String message) {
    if (shouldThrow) {
      thrownException = Exception('Mock debug error');
      throw thrownException!;
    }
    lastMessage = message;
    lastLevel = 'debug';
  }

  @override
  void info(String message) {
    if (shouldThrow) {
      thrownException = Exception('Mock info error');
      throw thrownException!;
    }
    lastMessage = message;
    lastLevel = 'info';
  }

  @override
  void warning(String message) {
    if (shouldThrow) {
      thrownException = Exception('Mock warning error');
      throw thrownException!;
    }
    lastMessage = message;
    lastLevel = 'warning';
  }

  @override
  void error(String message) {
    if (shouldThrow) {
      thrownException = Exception('Mock error');
      throw thrownException!;
    }
    lastMessage = message;
    lastLevel = 'error';
  }

  @override
  void fatal(String message) {
    if (shouldThrow) {
      thrownException = Exception('Mock fatal error');
      throw thrownException!;
    }
    lastMessage = message;
    lastLevel = 'fatal';
  }
}

void main() {
  group('PerformanceLogger - f4 acceptance tests', () {
    test('Performance metrics are logged correctly', () {
      final mockLogger = MockLoggerClient();
      final performanceLogger = PerformanceLogger(mockLogger);

      performanceLogger.logRenderTime('TestWidget', const Duration(milliseconds: 150));

      expect(mockLogger.lastMessage, isNotNull);
      expect(mockLogger.lastMessage, contains('TestWidget'));
      expect(mockLogger.lastMessage, contains('150'));
      expect(mockLogger.lastMessage, contains('ms'));
      expect(mockLogger.lastLevel, equals('info'));
    });

    test('Logging handles errors gracefully', () {
      final mockLogger = MockLoggerClient();
      mockLogger.shouldThrow = true;
      final performanceLogger = PerformanceLogger(mockLogger);

      expect(
        () => performanceLogger.logRenderTime('TestWidget', const Duration(milliseconds: 100)),
        returnsNormally,
      );
    });
  });
}

// === ARCHIVO: TOOLING.md ===
# Herramientas de trabajo

## Visual Studio Code

Depura el componente con la run-config de VS Code (panel Run and Debug, .vscode/launch.json): pone breakpoints donde implementas el reto y arranca en modo debug.

```
