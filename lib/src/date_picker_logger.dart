import 'package:flutter/foundation.dart';

/// Controls diagnostic logs produced by the date picker.
///
/// Logging is enabled in debug builds by default and is always disabled in
/// release and profile builds.
class DatePickerLogger {
  /// Whether diagnostic logs should be emitted in debug builds.
  static bool enabled = kDebugMode;

  /// Writes [message] when debug logging is enabled.
  static void log(String message) {
    if (enabled && kDebugMode) {
      debugPrint(message);
    }
  }
}
