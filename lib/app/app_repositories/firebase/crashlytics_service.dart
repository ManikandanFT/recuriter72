import 'package:firebase_crashlytics/firebase_crashlytics.dart';

/// Simple Crashlytics helper for easy bug tracking
class CrashlyticsService {
  static final FirebaseCrashlytics _crashlytics = FirebaseCrashlytics.instance;

  /// Set current screen name for better crash context
  static void setScreen(String screenName) {
    _crashlytics.setCustomKey('current_screen', screenName);
  }

  /// Set user ID for tracking user-specific crashes
  static void setUserId(String userId) {
    _crashlytics.setUserIdentifier(userId);
  }

  /// Log a message (breadcrumb) for debugging
  static void log(String message) {
    _crashlytics.log(message);
  }

  /// Record a non-fatal error with stack trace
  static void recordError(
    dynamic error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
  }) {
    _crashlytics.recordError(
      error,
      stack,
      reason: reason,
      fatal: fatal,
    );
  }

  /// Set custom key-value for debugging
  static void setCustomKey(String key, dynamic value) {
    _crashlytics.setCustomKey(key, value.toString());
  }

  /// Log API error with details
  static void logApiError({
    required String endpoint,
    required dynamic error,
    StackTrace? stack,
    String? phoneNumber,
  }) {
    _crashlytics.setCustomKey('api_endpoint', endpoint);
    if (phoneNumber != null) {
      _crashlytics.setCustomKey('phone_number', _maskPhone(phoneNumber));
    }
    _crashlytics.recordError(
      error,
      stack,
      reason: 'API Error: $endpoint',
    );
  }

  /// Mask phone number for privacy (show last 4 digits only)
  static String _maskPhone(String phone) {
    if (phone.length > 4) {
      return '****${phone.substring(phone.length - 4)}';
    }
    return '****';
  }
}
