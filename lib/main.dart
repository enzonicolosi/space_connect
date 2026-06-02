// ============================================================
//  Space Connect — Global Solution FIAP 2026
//  Integrantes:
//    Felipe Mion de Andrade  — RM 553715
//    Enzo Croquer            — RM 553213
//    Samuel Guilherme Monte  — RM 554154
//
// ============================================================
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'core/services/local_storage_service.dart';
import 'data/repositories/debris_repository.dart';
import 'viewmodels/debris_viewmodel.dart';
import 'viewmodels/favorites_viewmodel.dart';
import 'viewmodels/settings_viewmodel.dart';
import 'views/screens/splash_screen.dart';
import 'views/screens/home_screen.dart';
import 'views/screens/debris_list_screen.dart';
import 'views/screens/favorites_screen.dart';
import 'views/screens/about_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa SharedPreferences antes de tudo
  final storage = await LocalStorageService.getInstance();

  runApp(SpaceConnectApp(storage: storage));
}

class SpaceConnectApp extends StatelessWidget {
  final LocalStorageService storage;
  const SpaceConnectApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ViewModel de debris — consome repositório com NASA API + cache
        ChangeNotifierProvider(
          create: (_) => DebrisViewModel(DebrisRepository(storage)),
        ),
        // ViewModel de favoritos — persiste via SharedPreferences
        ChangeNotifierProvider(
          create: (_) => FavoritesViewModel(storage)..init(),
        ),
        // ViewModel de configurações — persiste via SharedPreferences
        ChangeNotifierProvider(
          create: (_) => SettingsViewModel(storage)..init(),
        ),
      ],
      child: MaterialApp(
        title: 'Space Connect',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFFF6B35),
            secondary: Color(0xFF4ECDC4),
            surface: Color(0xFF111827),
          ),
          scaffoldBackgroundColor: const Color(0xFF0A0E1A),
          textTheme: GoogleFonts.spaceGroteskTextTheme(ThemeData.dark().textTheme),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0A0E1A),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),
          cardTheme: CardThemeData(
            color: const Color(0xFF111827),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
          ),
          useMaterial3: true,
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => const SplashScreen(),
          '/home': (_) => const HomeScreen(),
          '/debris': (_) => const DebrisListScreen(),
          '/favorites': (_) => const FavoritesScreen(),
          '/about': (_) => const AboutScreen(),
        },
      ),
    );
  }
}