import 'dart:developer' as developer;

abstract final class AppLogger {
  static void info(String message) {
    developer.log(message, name: 'flutter_template');
  }

  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: 'flutter_template',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
