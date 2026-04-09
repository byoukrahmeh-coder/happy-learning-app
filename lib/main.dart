import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/splash_screen.dart';
import 'services/app_state.dart';
import 'services/audio_service.dart';
import 'services/game_content_service.dart';
import 'services/purchase_service.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Core services are created once and shared through Provider.
  final storageService = StorageService();
  final audioService = AudioService();
  final purchaseService = PurchaseService(storageService);
  final gameContentService = GameContentService();

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(
        storageService: storageService,
        audioService: audioService,
        purchaseService: purchaseService,
        gameContentService: gameContentService,
      ),
      child: const HappyLearningApp(),
    ),
  );
}

class HappyLearningApp extends StatelessWidget {
  const HappyLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Happy Learning',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFB8500),
          primary: const Color(0xFFFB8500),
          secondary: const Color(0xFF8ECAE6),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFBF2),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          foregroundColor: Color(0xFF3A3A5A),
          elevation: 0,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
