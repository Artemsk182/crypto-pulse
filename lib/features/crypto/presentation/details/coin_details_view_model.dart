import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../data/repositories/crypto_repository.dart';
import '../../domain/models/crypto_coin.dart';

class CoinDetailsViewModel extends ChangeNotifier {
  CoinDetailsViewModel({
    required CryptoRepository repository,
    required CryptoCoin initialCoin,
  }) : _repository = repository,
       _coin = initialCoin;

  final CryptoRepository _repository;

  CryptoCoin _coin;
  bool _isLoadingDetails = false;
  String? _errorMessage;

  CryptoCoin get coin => _coin;
  bool get isLoadingDetails => _isLoadingDetails;
  String? get errorMessage => _errorMessage;

  Future<void> loadDetails() async {
    if (_isLoadingDetails) {
      return;
    }

    _isLoadingDetails = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final loadedCoin = await _repository.loadCoinDetails(_coin.id);
      if (loadedCoin != null) {
        _coin = loadedCoin;
      }
    } on Object catch (error) {
      _errorMessage = _readableMessage(error);
    } finally {
      _isLoadingDetails = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite() async {
    _coin = await _repository.setFavorite(_coin, !_coin.isFavorite);
    notifyListeners();
  }

  String _readableMessage(Object error) {
    if (error is AppException) {
      return error.message;
    }

    return 'Не вдалося завантажити опис монети.';
  }
}
