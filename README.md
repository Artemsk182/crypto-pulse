# Crypto Pulse

Small Flutter app for tracking the top 20 cryptocurrencies from CoinGecko. It opens with a branded splash screen, loads a local SQLite snapshot immediately, refreshes live data in the background, and keeps favorite coins after app restart.

## Stack

- Flutter / Dart
- MVVM-style presentation layer with `ChangeNotifier` + `provider`
- Repository pattern as the single source of truth
- `http` for CoinGecko
- `sqflite` for local market cache with seeded data
- `shared_preferences` for favorite coin ids
- `cached_network_image` for smooth coin icons

## Architecture

The project is split by responsibility:

- `lib/core` - config, errors, formatting helpers
- `lib/features/crypto/domain` - app models
- `lib/features/crypto/data` - API service, SQLite cache, favorite storage, repository
- `lib/features/crypto/presentation` - screens, view models, small widgets
- `lib/features/splash` - startup screen

The UI does not call API, SQLite, or preferences directly. ViewModels expose immutable UI state and commands; repositories coordinate remote and local data.

## Run

```bash
flutter pub get
flutter run
```

Optional CoinGecko API key or endpoint override:

```bash
flutter run --dart-define=COINGECKO_API_KEY=your_key
flutter run --dart-define=COINGECKO_BASE_URL=https://api.coingecko.com/api/v3
```

Do not commit real keys. For a production app, truly secret API credentials should live behind a backend proxy, because mobile binaries can be inspected.

## Verification

```bash
dart format .
flutter analyze
flutter test
```

## Done

- Splash screen with a maximum wait of 3.5 seconds.
- Top 20 coin list with icon, name, ticker, price, 24h change color, local search, and pull-to-refresh.
- Details screen with market cap, high/low 24h, description loading, and favorite button.
- SQLite seeded cache so the app installs with data and does not wait on API before showing content.
- Favorite persistence through `shared_preferences`.

## Notes

CoinGecko public API can rate-limit anonymous traffic. The app keeps the cached list visible and shows a recoverable error message if refresh fails.
