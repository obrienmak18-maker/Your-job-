import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

/// Centralized Firebase initialization and service access.
abstract final class FirebaseService {
  static FirebaseApp? _app;
  static bool _initialized = false;

  static bool get isInitialized => _initialized;

  static Future<bool> initialize() async {
    if (_initialized) return true;

    try {
      _app = await Firebase.initializeApp(
        options: _getPlatformOptions(),
      );
      _initialized = true;

      await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);

      return true;
    } catch (e) {
      _initialized = false;
      return false;
    }
  }

  static FirebaseOptions? _getPlatformOptions() {
    // Options are loaded from platform files
    return null;
  }

  static void reset() {
    _initialized = false;
    _app = null;
  }
}