class CryptoCoin {
  const CryptoCoin({
    required this.id,
    required this.symbol,
    required this.name,
    required this.imageUrl,
    required this.currentPrice,
    required this.marketCap,
    required this.marketCapRank,
    required this.high24h,
    required this.low24h,
    required this.priceChangePercentage24h,
    required this.lastUpdated,
    this.description,
    this.isFavorite = false,
  });

  final String id;
  final String symbol;
  final String name;
  final String imageUrl;
  final double currentPrice;
  final double marketCap;
  final int marketCapRank;
  final double? high24h;
  final double? low24h;
  final double? priceChangePercentage24h;
  final DateTime lastUpdated;
  final String? description;
  final bool isFavorite;

  factory CryptoCoin.fromMarketJson(Map<String, dynamic> json) {
    return CryptoCoin(
      id: json['id'] as String,
      symbol: (json['symbol'] as String).toUpperCase(),
      name: json['name'] as String,
      imageUrl: json['image'] as String? ?? '',
      currentPrice: _readRequiredDouble(json['current_price']),
      marketCap: _readRequiredDouble(json['market_cap']),
      marketCapRank: (json['market_cap_rank'] as num?)?.toInt() ?? 0,
      high24h: _readNullableDouble(json['high_24h']),
      low24h: _readNullableDouble(json['low_24h']),
      priceChangePercentage24h: _readNullableDouble(
        json['price_change_percentage_24h'],
      ),
      lastUpdated:
          DateTime.tryParse(json['last_updated'] as String? ?? '') ??
          DateTime.now().toUtc(),
    );
  }

  factory CryptoCoin.fromDatabaseMap(Map<String, Object?> map) {
    return CryptoCoin(
      id: map['id'] as String,
      symbol: map['symbol'] as String,
      name: map['name'] as String,
      imageUrl: map['image_url'] as String,
      currentPrice: (map['current_price'] as num).toDouble(),
      marketCap: (map['market_cap'] as num).toDouble(),
      marketCapRank: (map['market_cap_rank'] as num).toInt(),
      high24h: (map['high_24h'] as num?)?.toDouble(),
      low24h: (map['low_24h'] as num?)?.toDouble(),
      priceChangePercentage24h: (map['price_change_percentage_24h'] as num?)
          ?.toDouble(),
      lastUpdated: DateTime.parse(map['last_updated'] as String),
      description: map['description'] as String?,
    );
  }

  Map<String, Object?> toDatabaseMap() {
    return {
      'id': id,
      'symbol': symbol,
      'name': name,
      'image_url': imageUrl,
      'current_price': currentPrice,
      'market_cap': marketCap,
      'market_cap_rank': marketCapRank,
      'high_24h': high24h,
      'low_24h': low24h,
      'price_change_percentage_24h': priceChangePercentage24h,
      'last_updated': lastUpdated.toUtc().toIso8601String(),
      'description': description,
    };
  }

  CryptoCoin copyWith({
    String? id,
    String? symbol,
    String? name,
    String? imageUrl,
    double? currentPrice,
    double? marketCap,
    int? marketCapRank,
    double? high24h,
    double? low24h,
    double? priceChangePercentage24h,
    DateTime? lastUpdated,
    String? description,
    bool? isFavorite,
  }) {
    return CryptoCoin(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      currentPrice: currentPrice ?? this.currentPrice,
      marketCap: marketCap ?? this.marketCap,
      marketCapRank: marketCapRank ?? this.marketCapRank,
      high24h: high24h ?? this.high24h,
      low24h: low24h ?? this.low24h,
      priceChangePercentage24h:
          priceChangePercentage24h ?? this.priceChangePercentage24h,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  static double _readRequiredDouble(Object? value) {
    if (value is num) {
      return value.toDouble();
    }

    return 0;
  }

  static double? _readNullableDouble(Object? value) {
    if (value is num) {
      return value.toDouble();
    }

    return null;
  }
}
