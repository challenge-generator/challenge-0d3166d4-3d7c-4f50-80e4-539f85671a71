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