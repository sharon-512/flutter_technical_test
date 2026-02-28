import 'dart:developer';

class AppLogger {
  const AppLogger._();

  static void info(String message) {
    log(message, name: 'INFO');
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    log(message, name: 'ERROR', error: error, stackTrace: stackTrace);
  }
}
