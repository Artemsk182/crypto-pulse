import 'package:crypto_tracker/features/crypto/domain/models/crypto_coin.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CryptoCoin', () {
    test('parses CoinGecko market payload', () {
      final coin = CryptoCoin.fromMarketJson({
        'id': 'bitcoin',
        'symbol': 'btc',
        'name': 'Bitcoin',
        'image': 'https://example.com/btc.png',
        'current_price': 76594,
        'market_cap': 1534993087913,
        'market_cap_rank': 1,
        'high_24h': 77703,
        'low_24h': 76452,
        'price_change_percentage_24h': -1.01257,
        'last_updated': '2026-05-26T09:11:57.198Z',
      });

      expect(coin.id, 'bitcoin');
      expect(coin.symbol, 'BTC');
      expect(coin.currentPrice, 76594);
      expect(coin.marketCapRank, 1);
      expect(coin.priceChangePercentage24h, -1.01257);
    });

    test('copyWith keeps market data and updates favorite flag', () {
      final coin = CryptoCoin.fromDatabaseMap({
        'id': 'ethereum',
        'symbol': 'ETH',
        'name': 'Ethereum',
        'image_url': 'https://example.com/eth.png',
        'current_price': 2093.6,
        'market_cap': 252687924871,
        'market_cap_rank': 2,
        'high_24h': 2135.69,
        'low_24h': 2084.19,
        'price_change_percentage_24h': -1.06356,
        'last_updated': '2026-05-26T09:11:57.597Z',
        'description': 'Layer 1 network',
      });

      final favoriteCoin = coin.copyWith(isFavorite: true);

      expect(favoriteCoin.id, coin.id);
      expect(favoriteCoin.description, 'Layer 1 network');
      expect(favoriteCoin.isFavorite, isTrue);
    });

    test('uses safe defaults for malformed market payloads', () {
      final coin = CryptoCoin.fromMarketJson({
        'id': 42,
        'symbol': null,
        'name': null,
        'current_price': 'unknown',
        'market_cap_rank': 'first',
        'last_updated': 'not-a-date',
      });

      expect(coin.id, '');
      expect(coin.symbol, '');
      expect(coin.currentPrice, 0);
      expect(coin.marketCapRank, 0);
      expect(
        coin.lastUpdated,
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
    });
  });
}
