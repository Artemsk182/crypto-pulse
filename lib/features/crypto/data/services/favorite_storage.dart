import 'package:shared_preferences/shared_preferences.dart';

class FavoriteStorage {
  static const _favoritesKey = 'favorite_coin_ids';

  Future<Set<String>> readFavoriteIds() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getStringList(_favoritesKey)?.toSet() ?? <String>{};
  }

  Future<bool> isFavorite(String coinId) async {
    final favorites = await readFavoriteIds();
    return favorites.contains(coinId);
  }

  Future<void> setFavorite({
    required String coinId,
    required bool isFavorite,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final favorites =
        preferences.getStringList(_favoritesKey)?.toSet() ?? <String>{};

    if (isFavorite) {
      favorites.add(coinId);
    } else {
      favorites.remove(coinId);
    }

    await preferences.setStringList(
      _favoritesKey,
      favorites.toList(growable: false)..sort(),
    );
  }
}
