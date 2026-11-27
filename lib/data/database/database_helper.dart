//lib/data/database/database_helper.dart
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._internal();
  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'feeling_bite.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE player_stats (
            id INTEGER PRIMARY KEY,
            highest_score INTEGER NOT NULL,
            current_day INTEGER NOT NULL,
            hunger REAL NOT NULL,
            energy REAL NOT NULL,
            happiness REAL NOT NULL
          )
        ''');

        // Data awal default saat pertama kali install
        await db.insert('player_stats', {
          'id': 1,
          'highest_score': 0,
          'current_day': 1,
          'hunger': 0.8,
          'energy': 0.8,
          'happiness': 0.8,
        });
      },
    );
  }

  Future<int> getHighestScore() async {
    final db = await database;
    final result = await db.query(
      'player_stats',
      columns: ['highest_score'],
      where: 'id = ?',
      whereArgs: [1],
    );

    if (result.isNotEmpty) {
      return result.first['highest_score'] as int;
    }
    return 0;
  }

  Future<void> updateHighestScore(int newScore) async {
    final db = await database;
    final currentHighest = await getHighestScore();
    if (newScore > currentHighest) {
      await db.update(
        'player_stats',
        {'highest_score': newScore},
        where: 'id = ?',
        whereArgs: [1],
      );
    }
  }
}