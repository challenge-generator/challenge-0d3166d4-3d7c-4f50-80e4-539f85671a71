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