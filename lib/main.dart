import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'features/crypto/data/repositories/crypto_repository.dart';
import 'features/crypto/data/services/coin_gecko_api_service.dart';
import 'features/crypto/data/services/crypto_cache_database.dart';
import 'features/crypto/data/services/favorite_storage.dart';
import 'features/crypto/presentation/list/crypto_list_page.dart';
import 'features/crypto/presentation/list/crypto_list_view_model.dart';
import 'features/splash/presentation/splash_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CryptoTrackerBootstrap());
}

class CryptoTrackerBootstrap extends StatelessWidget {
  const CryptoTrackerBootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<CoinGeckoApiService>(
          create: (_) => CoinGeckoApiService(client: http.Client()),
          dispose: (_, service) => service.dispose(),
        ),
        Provider<CryptoCacheDatabase>(
          create: (_) => CryptoCacheDatabase(),
          dispose: (_, database) => database.close(),
        ),
        Provider<FavoriteStorage>(create: (_) => FavoriteStorage()),
        Provider<CryptoRepository>(
          create: (context) => CryptoRepository(
            apiService: context.read<CoinGeckoApiService>(),
            cacheDatabase: context.read<CryptoCacheDatabase>(),
            favoriteStorage: context.read<FavoriteStorage>(),
          ),
        ),
        ChangeNotifierProvider<CryptoListViewModel>(
          create: (context) =>
              CryptoListViewModel(repository: context.read<CryptoRepository>()),
        ),
      ],
      child: const CryptoTrackerApp(),
    );
  }
}

class CryptoTrackerApp extends StatelessWidget {
  const CryptoTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crypto Pulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006D77),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9FA),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Color(0xFFF7F9FA),
          foregroundColor: Color(0xFF172026),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: Color(0xFFE4E8EB)),
          ),
        ),
      ),
      routes: {
        SplashPage.routeName: (_) => const SplashPage(),
        CryptoListPage.routeName: (_) => const CryptoListPage(),
      },
      initialRoute: SplashPage.routeName,
    );
  }
}
