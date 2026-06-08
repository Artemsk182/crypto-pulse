import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/repositories/crypto_repository.dart';
import '../../domain/models/crypto_coin.dart';

enum CryptoListStatus { bootstrapping, ready, failure }

enum CryptoListFilter { all, favorites }

class CryptoListViewModel extends ChangeNotifier {
  CryptoListViewModel({required CryptoRepository repository})
    : _repository = repository;

  final CryptoRepository _repository;

  List<CryptoCoin> _coins = const [];
  String _searchQuery = '';
  CryptoListFilter _filter = CryptoListFilter.all;
  CryptoListStatus _status = CryptoListStatus.bootstrapping;
  bool _isRefreshing = false;
  bool _hasBootstrapped = false;
  String? _errorMessage;
  Future<void>? _refreshInFlight;

  CryptoListStatus get status => _status;
  List<CryptoCoin> get coins => _coins;
  String get searchQuery => _searchQuery;
  CryptoListFilter get filter => _filter;
  bool get isRefreshing => _isRefreshing;
  String? get errorMessage => _errorMessage;

  bool get isInitialLoading {
    return _status == CryptoListStatus.bootstrapping && _coins.isEmpty;
  }

  List<CryptoCoin> get filteredCoins {
    final query = _searchQuery.trim().toLowerCase();
    final scopedCoins = _filter == CryptoListFilter.favorites
        ? _coins.where((coin) => coin.isFavorite)
        : _coins;

    if (query.isEmpty) {
      return scopedCoins.toList(growable: false);
    }

    return scopedCoins
        .where((coin) {
          return coin.name.toLowerCase().contains(query) ||
              coin.symbol.toLowerCase().contains(query);
        })
        .toList(growable: false);
  }

  Future<void> bootstrap() async {
    if (_hasBootstrapped) {
      final inFlight = _refreshInFlight;
      if (inFlight != null) {
        await inFlight;
      }
      return;
    }

    _hasBootstrapped = true;
    _status = CryptoListStatus.bootstrapping;
    notifyListeners();

    try {
      _coins = await _repository.loadCachedMarkets();
      _status = CryptoListStatus.ready;
      notifyListeners();
    } on Object catch (error) {
      _status = CryptoListStatus.failure;
      _errorMessage = _readableMessage(error);
      notifyListeners();
    }

    await refreshMarkets(silent: true);
  }

  Future<void> refreshMarkets({bool silent = false}) async {
    final currentRefresh = _refreshInFlight;
    if (currentRefresh != null) {
      return currentRefresh;
    }

    final nextRefresh = _refreshMarkets(silent: silent);
    _refreshInFlight = nextRefresh;
    return nextRefresh;
  }

  Future<void> _refreshMarkets({required bool silent}) async {
    _isRefreshing = true;
    if (!silent) {
      _errorMessage = null;
    }
    notifyListeners();

    try {
      _coins = await _repository.refreshMarkets();
      _status = CryptoListStatus.ready;
      _errorMessage = null;
    } on Object catch (error) {
      _status = _coins.isEmpty
          ? CryptoListStatus.failure
          : CryptoListStatus.ready;
      _errorMessage = _readableMessage(error);
    } finally {
      _isRefreshing = false;
      _refreshInFlight = null;
      notifyListeners();
    }
  }

  Future<void> syncFromCache() async {
    try {
      _coins = await _repository.loadCachedMarkets();
      _status = CryptoListStatus.ready;
      notifyListeners();
    } on Object catch (error) {
      _errorMessage = _readableMessage(error);
      notifyListeners();
    }
  }

  void setSearchQuery(String value) {
    if (_searchQuery == value) {
      return;
    }

    _searchQuery = value;
    notifyListeners();
  }

  void setFilter(CryptoListFilter value) {
    if (_filter == value) {
      return;
    }

    _filter = value;
    notifyListeners();
  }

  Future<void> toggleFavorite(CryptoCoin coin) async {
    final updatedCoin = await _repository.setFavorite(coin, !coin.isFavorite);
    _replaceCoin(updatedCoin);
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _replaceCoin(CryptoCoin updatedCoin) {
    _coins = [
      for (final coin in _coins) coin.id == updatedCoin.id ? updatedCoin : coin,
    ];
    notifyListeners();
  }

  String _readableMessage(Object error) {
    if (error is AppException) {
      return error.message;
    }

    return 'Не вдалося оновити дані. Перевірте інтернет і спробуйте ще раз.';
  }
}
