import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'database/database.dart';
import 'pages/about_screen.dart';
import 'pages/choose_language.dart';
import 'pages/choose_location.dart';
import 'pages/loading_screen.dart';

void main() {
  if (defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS) {
    WidgetsFlutterBinding.ensureInitialized();
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      initializeDatabase();
    }
    WakelockPlus.enable(); // 🔥 Prevent screen from turning off
  }

  void initializeDatabase() =>
      TimeDatabase().initializedDB().whenComplete(() async {
        await TimeDatabase().addLocations();
        await TimeDatabase().addLanguages();
      });

  @override
  void dispose() {
    WakelockPlus.disable(); // Restore normal behavior
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/': (context) => const AboutScreen(),
      '/default': (context) => const LoadingScreen(),
      '/location': (context) => ChooseLocation(),
      '/language': (context) => ChooseLanguage(),
    },
  );
}
