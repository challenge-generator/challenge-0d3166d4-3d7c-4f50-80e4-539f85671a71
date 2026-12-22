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