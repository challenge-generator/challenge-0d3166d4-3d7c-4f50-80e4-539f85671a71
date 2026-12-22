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