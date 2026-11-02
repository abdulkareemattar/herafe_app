import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:harafi/core/constants/app_constants.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/router/app_router.dart';
import 'package:harafi/core/services/shared_prefs_service.dart';
import 'package:harafi/shared/utils/push_notification_service.dart';

import 'package:harafi/core/network/supabase_logger.dart';

import 'shared/utils/push_notification_service.dart'; // Make sure SupabaseLoggerClient is imported

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.presentError(details);
    debugPrint('[GLOBAL_FLUTTER_ERROR] ${details.exceptionAsString()}');
    if (details.stack != null) {
      debugPrintStack(stackTrace: details.stack);
    }
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('[GLOBAL_PLATFORM_ERROR] $error');
    debugPrintStack(stackTrace: stack);
    return true;
  };

  // Automatically initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize SharedPreferences
  final sharedPrefs = await SharedPreferences.getInstance();

  // Initialize Supabase BEFORE running the app
  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
     httpClient: SupabaseLoggerClient(), // Add the network interceptor
  );

  // Initialize Push Notifications
  await PushNotificationService.initialize(rootNavigatorKey);

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(sharedPrefs)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  
  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  Widget build(BuildContext context) {
    final appRouter = ref.watch(goRouterProvider);

    // ScreenUtilInit used to responsively size widgets across the app
    return ScreenUtilInit(
      designSize: const Size(
        375,
        812,
      ), // standard design size (eg. iPhone X/11)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          title: 'Harafi',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ar', ''), Locale('en', '')],
          locale: const Locale('ar', ''), // Default locale
          // Dynamically handle text direction based on current locale
          builder: (context, widget) {
            final locale = Localizations.maybeLocaleOf(context);
            final direction = locale?.languageCode == 'en'
                ? TextDirection.ltr
                : TextDirection.rtl;

            return Directionality(textDirection: direction, child: widget!);
          },
          routerConfig: appRouter,
        );
      },
    );
  }
}
