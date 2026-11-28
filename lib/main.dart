import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/core/router/app_router.dart';
import 'package:your_job/core/theme/app_theme.dart';
import 'package:your_job/core/storage/offline_storage.dart';
import 'package:your_job/core/services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Provider API keys must never be loaded from a client-side .env file.
  // AI requests will be enabled through a secured backend endpoint.

  // Initialize offline storage
  await OfflineStorageService.initialize();

  // Initialize Firebase
  await FirebaseService.initialize();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF171B24),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    const ProviderScope(
      child: YourJobApp(),
    ),
  );
}

/// Root application widget for YOUR JOB.
class YourJobApp extends ConsumerWidget {
  const YourJobApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'YOUR JOB',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      routerConfig: router,
    );
  }
}