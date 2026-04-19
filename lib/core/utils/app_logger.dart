import 'package:logger/logger.dart';

final Logger _logger = Logger();

enum LogType { trace, debug, info, warning, error, fatal, off }

class AppLogger {
  static void log(dynamic message, {LogType logType = LogType.debug}) {
    _logger.log(_logTypeToLogLevel(logType), message);
  }

  static void logError(
    dynamic message, {
    dynamic error,
    StackTrace? stackTrace,
  }) {
    _logger.log(Level.error, message, error: error, stackTrace: stackTrace);
  }

  static Level _logTypeToLogLevel(LogType logType) {
    switch (logType) {
      case LogType.trace:
        return Level.trace;
      case LogType.debug:
        return Level.debug;
      case LogType.info:
        return Level.info;
      case LogType.warning:
        return Level.warning;
      case LogType.error:
        return Level.error;
      case LogType.fatal:
        return Level.fatal;
      case LogType.off:
        return Level.off;
    }
  }
}

