# Crypto Pulse

Flutter application for tracking the top 20 cryptocurrencies from CoinGecko.

## Stack

- Flutter, Dart
- MVVM with `ChangeNotifier` and `provider`
- Repository layer for API/cache coordination
- `http` for CoinGecko requests
- `sqflite` for seeded market cache
- `shared_preferences` for favorites
- `cached_network_image` for coin icons

## Structure

- `lib/core` - app config, errors, formatting
- `lib/features/crypto/domain` - models
- `lib/features/crypto/data` - API, SQLite cache, favorites storage, repository
- `lib/features/crypto/presentation` - pages, view models, widgets
- `lib/features/splash` - startup screen

## Run

```bash
flutter pub get
flutter run
```

Optional CoinGecko config:

```bash
flutter run --dart-define=COINGECKO_API_KEY=your_key
flutter run --dart-define=COINGECKO_BASE_URL=https://api.coingecko.com/api/v3
```

## Checks

```bash
dart format .
flutter analyze
flutter test
flutter build apk --release
```

## Notes

- The app starts from seeded SQLite data and refreshes CoinGecko in the background.
- Favorites are stored locally and survive app restarts.
- Production release signing is not configured in this test project.
