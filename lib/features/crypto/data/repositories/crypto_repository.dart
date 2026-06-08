import '../../domain/models/crypto_coin.dart';
import '../services/coin_gecko_api_service.dart';
import '../services/crypto_cache_database.dart';
import '../services/favorite_storage.dart';

class CryptoRepository {
  const CryptoRepository({
    required CoinGeckoApiService apiService,
    required CryptoCacheDatabase cacheDatabase,
    required FavoriteStorage favoriteStorage,
  }) : _apiService = apiService,
       _cacheDatabase = cacheDatabase,
       _favoriteStorage = favoriteStorage;

  final CoinGeckoApiService _apiService;
  final CryptoCacheDatabase _cacheDatabase;
  final FavoriteStorage _favoriteStorage;

  Future<List<CryptoCoin>> loadCachedMarkets() async {
    final coins = await _cacheDatabase.getCoins();
    return _applyFavorites(coins);
  }

  Future<List<CryptoCoin>> refreshMarkets() async {
    final remoteCoins = await _apiService.fetchMarkets();
    await _cacheDatabase.upsertCoins(remoteCoins);
    return loadCachedMarkets();
  }

  Future<CryptoCoin?> loadCoin(String id) async {
    final coin = await _cacheDatabase.getCoin(id);
    if (coin == null) {
      return null;
    }

    return _applyFavorite(coin);
  }

  Future<CryptoCoin?> loadCoinDetails(String id) async {
    final cachedCoin = await loadCoin(id);
    if (cachedCoin == null) {
      return null;
    }

    final description = cachedCoin.description;
    if (description != null &&
        description.isNotEmpty &&
        !description.startsWith('Seeded market snapshot')) {
      return cachedCoin;
    }

    final remoteDescription = await _apiService.fetchCoinDescription(id);
    if (remoteDescription == null || remoteDescription.isEmpty) {
      return cachedCoin;
    }

    await _cacheDatabase.updateDescription(id, remoteDescription);
    return cachedCoin.copyWith(description: remoteDescription);
  }

  Future<CryptoCoin> setFavorite(CryptoCoin coin, bool isFavorite) async {
    await _favoriteStorage.setFavorite(coinId: coin.id, isFavorite: isFavorite);

    return coin.copyWith(isFavorite: isFavorite);
  }

  Future<List<CryptoCoin>> _applyFavorites(List<CryptoCoin> coins) async {
    final favorites = await _favoriteStorage.readFavoriteIds();
    return coins
        .map((coin) => coin.copyWith(isFavorite: favorites.contains(coin.id)))
        .toList(growable: false);
  }

  Future<CryptoCoin> _applyFavorite(CryptoCoin coin) async {
    final isFavorite = await _favoriteStorage.isFavorite(coin.id);
    return coin.copyWith(isFavorite: isFavorite);
  }
}
