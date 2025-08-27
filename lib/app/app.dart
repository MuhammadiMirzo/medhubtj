import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'router.dart';
import 'theme/theme.dart';
import '../core/network/fake_api_client.dart';

class MedHubApp extends ConsumerStatefulWidget {
  const MedHubApp({super.key});

  @override
  ConsumerState<MedHubApp> createState() => _MedHubAppState();
}

class _MedHubAppState extends ConsumerState<MedHubApp> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Load environment variables
    await dotenv.load(fileName: '.env');
    
    // Initialize Hive
    await Hive.initFlutter();
    
    // Initialize fake API client with mock data
    FakeApiClient().initializeMockData();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MEDHUB.TJ',
      debugShowCheckedModeBanner: false,
      
      // Localization
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      
      // Theme
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.system,
      
      // Router
      routerConfig: appRouter,
      
      // Builder for dynamic theme changes
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: MediaQuery.of(context).textScaler.clamp(
              minScaleFactor: 0.8,
              maxScaleFactor: 1.4,
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
