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
      id: _readString(json['id']),
      symbol: _readString(json['symbol']).toUpperCase(),
      name: _readString(json['name']),
      imageUrl: _readString(json['image']),
      currentPrice: _readRequiredDouble(json['current_price']),
      marketCap: _readRequiredDouble(json['market_cap']),
      marketCapRank: _readInt(json['market_cap_rank']),
      high24h: _readNullableDouble(json['high_24h']),
      low24h: _readNullableDouble(json['low_24h']),
      priceChangePercentage24h: _readNullableDouble(
        json['price_change_percentage_24h'],
      ),
      lastUpdated: _readDateTime(json['last_updated']),
    );
  }

  factory CryptoCoin.fromDatabaseMap(Map<String, Object?> map) {
    return CryptoCoin(
      id: _readString(map['id']),
      symbol: _readString(map['symbol']),
      name: _readString(map['name']),
      imageUrl: _readString(map['image_url']),
      currentPrice: _readRequiredDouble(map['current_price']),
      marketCap: _readRequiredDouble(map['market_cap']),
      marketCapRank: _readInt(map['market_cap_rank']),
      high24h: _readNullableDouble(map['high_24h']),
      low24h: _readNullableDouble(map['low_24h']),
      priceChangePercentage24h: _readNullableDouble(
        map['price_change_percentage_24h'],
      ),
      lastUpdated: _readDateTime(map['last_updated']),
      description: _readNullableString(map['description']),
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

  static int _readInt(Object? value) {
    if (value is num) {
      return value.toInt();
    }

    return 0;
  }

  static String _readString(Object? value) {
    return value is String ? value : '';
  }

  static String? _readNullableString(Object? value) {
    return value is String && value.isNotEmpty ? value : null;
  }

  static DateTime _readDateTime(Object? value) {
    if (value is String) {
      final parsedValue = DateTime.tryParse(value);
      if (parsedValue != null) {
        return parsedValue;
      }
    }

    return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  }
}
