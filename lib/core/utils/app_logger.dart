import 'package:logger/logger.dart';

final Logger _logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 8,
    colors: true,
    printEmojis: true,
    dateTimeFormat: DateTimeFormat.dateAndTime,
  ),
);

class AppLogger {
  static void info(String message, {String tag = 'INFO'}) {
    _logger.i('[$tag] $message');
  }

  static void warning(String message, {String tag = 'WARNING'}) {
    _logger.w('[$tag] $message');
  }

  static void error(String message, {String tag = 'ERROR', dynamic error, StackTrace? stackTrace}) {
    _logger.e('[$tag] $message', error: error, stackTrace: stackTrace);
    // TODO: In prod environment, error() should also report to a crash service hook
  }
}
