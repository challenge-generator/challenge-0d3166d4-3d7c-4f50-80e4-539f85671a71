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