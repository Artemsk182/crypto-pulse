import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/config/app_config.dart';
import '../../../../core/errors/app_exception.dart';
import '../../domain/models/crypto_coin.dart';

class CoinGeckoApiService {
  CoinGeckoApiService({required http.Client client}) : _client = client;

  final http.Client _client;

  Future<List<CryptoCoin>> fetchMarkets() async {
    final uri = Uri.parse('${AppConfig.coinGeckoBaseUrl}/coins/markets')
        .replace(
          queryParameters: const {
            'vs_currency': 'usd',
            'order': 'market_cap_desc',
            'per_page': '${AppConfig.marketPageSize}',
            'page': '1',
          },
        );

    final response = await _client.get(uri, headers: _headers);
    if (response.statusCode != 200) {
      throw ApiException(
        'CoinGecko returned ${response.statusCode} for markets.',
      );
    }

    final payload = jsonDecode(response.body);
    if (payload is! List) {
      throw const ApiException('CoinGecko markets response is not a list.');
    }

    return payload
        .whereType<Map<String, dynamic>>()
        .map(CryptoCoin.fromMarketJson)
        .where((coin) => coin.id.isNotEmpty && coin.symbol.isNotEmpty)
        .toList(growable: false);
  }

  Future<String?> fetchCoinDescription(String coinId) async {
    final uri = Uri.parse('${AppConfig.coinGeckoBaseUrl}/coins/$coinId')
        .replace(
          queryParameters: const {
            'localization': 'false',
            'tickers': 'false',
            'market_data': 'false',
            'community_data': 'false',
            'developer_data': 'false',
            'sparkline': 'false',
          },
        );

    final response = await _client.get(uri, headers: _headers);
    if (response.statusCode != 200) {
      throw ApiException(
        'CoinGecko returned ${response.statusCode} for coin details.',
      );
    }

    final payload = jsonDecode(response.body);
    if (payload is! Map<String, dynamic>) {
      throw const ApiException('CoinGecko details response is not an object.');
    }

    final description = payload['description'];
    if (description is! Map<String, dynamic>) {
      return null;
    }

    final englishDescription = description['en'];
    return _stripHtml(
      englishDescription is String ? englishDescription : null,
    ).trim();
  }

  Map<String, String> get _headers {
    return {
      'accept': 'application/json',
      if (AppConfig.coinGeckoApiKey.isNotEmpty)
        'x-cg-demo-api-key': AppConfig.coinGeckoApiKey,
    };
  }

  String _stripHtml(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '';
    }

    return value
        .replaceAll(RegExp('<[^>]*>'), ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  void dispose() {
    _client.close();
  }
}
