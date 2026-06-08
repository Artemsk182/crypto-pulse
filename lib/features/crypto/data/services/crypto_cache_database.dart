import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

import '../../../../core/errors/app_exception.dart';
import '../../domain/models/crypto_coin.dart';
import '../seed/seed_coins.dart';

class CryptoCacheDatabase {
  Database? _database;

  Future<List<CryptoCoin>> getCoins() async {
    final database = await _open();
    await ensureSeeded();
    final rows = await database.query(
      _coinsTable,
      orderBy: 'market_cap_rank ASC',
    );

    return rows.map(CryptoCoin.fromDatabaseMap).toList(growable: false);
  }

  Future<CryptoCoin?> getCoin(String id) async {
    final database = await _open();
    final rows = await database.query(
      _coinsTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (rows.isEmpty) {
      return null;
    }

    return CryptoCoin.fromDatabaseMap(rows.first);
  }

  Future<void> upsertCoins(List<CryptoCoin> coins) async {
    if (coins.isEmpty) {
      return;
    }

    final database = await _open();
    final descriptions = await _readDescriptions(database);
    final batch = database.batch();

    for (final coin in coins) {
      batch.insert(
        _coinsTable,
        coin
            .copyWith(description: coin.description ?? descriptions[coin.id])
            .toDatabaseMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<void> updateDescription(String id, String description) async {
    final database = await _open();
    await database.update(
      _coinsTable,
      {'description': description},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> ensureSeeded() async {
    final database = await _open();
    final count = Sqflite.firstIntValue(
      await database.rawQuery('SELECT COUNT(*) FROM $_coinsTable'),
    );

    if (count == 0) {
      await _insertSeedRows(database);
    }
  }

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }

  Future<Database> _open() async {
    final currentDatabase = _database;
    if (currentDatabase != null) {
      return currentDatabase;
    }

    try {
      final databasePath = await getDatabasesPath();
      final fullPath = path.join(databasePath, 'crypto_tracker.sqlite');
      final database = await openDatabase(
        fullPath,
        version: 1,
        onCreate: (database, _) async {
          await database.execute(_createCoinsTableSql);
          await _insertSeedRows(database);
        },
      );
      _database = database;

      return database;
    } on Object catch (error) {
      throw CacheException('Unable to open local SQLite cache.', cause: error);
    }
  }

  Future<Map<String, String>> _readDescriptions(Database database) async {
    final rows = await database.query(
      _coinsTable,
      columns: ['id', 'description'],
      where: 'description IS NOT NULL AND description != ?',
      whereArgs: [''],
    );

    return Map<String, String>.fromEntries(
      rows.map((row) {
        final id = row['id'];
        final description = row['description'];
        if (id is String && description is String) {
          return MapEntry(id, description);
        }

        return null;
      }).whereType<MapEntry<String, String>>(),
    );
  }

  Future<void> _insertSeedRows(Database database) async {
    final batch = database.batch();
    for (final row in SeedCoins.marketRows) {
      batch.insert(
        _coinsTable,
        row,
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    await batch.commit(noResult: true);
  }

  static const _coinsTable = 'coins';

  static const _createCoinsTableSql =
      '''
CREATE TABLE $_coinsTable (
  id TEXT PRIMARY KEY,
  symbol TEXT NOT NULL,
  name TEXT NOT NULL,
  image_url TEXT NOT NULL,
  current_price REAL NOT NULL,
  market_cap REAL NOT NULL,
  market_cap_rank INTEGER NOT NULL,
  high_24h REAL,
  low_24h REAL,
  price_change_percentage_24h REAL,
  last_updated TEXT NOT NULL,
  description TEXT
)
''';
}
