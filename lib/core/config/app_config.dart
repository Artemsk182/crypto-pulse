class AppConfig {
  const AppConfig._();

  static const coinGeckoBaseUrl = String.fromEnvironment(
    'COINGECKO_BASE_URL',
    defaultValue: 'https://api.coingecko.com/api/v3',
  );

  static const coinGeckoApiKey = String.fromEnvironment(
    'COINGECKO_API_KEY',
    defaultValue: '',
  );

  static const marketPageSize = 20;
  static const splashMaxWait = Duration(milliseconds: 3500);
  static const splashMinimumVisibility = Duration(milliseconds: 1800);
}
