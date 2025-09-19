import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;
  static late List synonms;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = '$databasePath/yslt.db';
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    // Define your table creation statements
    final tableStatements = [
      '''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL,
        password TEXT NOT NULL
      )
    ''',
      '''
      CREATE TABLE IF NOT EXISTS words (
          id INTEGER PRIMARY KEY,
          wordInAr TEXT NOT NULL
        )
    ''',
      '''
      CREATE TABLE IF NOT EXISTS savedLogin (
          logined INTEGER 
        )
    ''',
    ];

    // Execute each statement in a batch
    await db.transaction((txn) async {
      for (final statement in tableStatements) {
        await txn.execute(statement);
      }
    });

    await insertWordsData(db);
  }

  insertWordsData(Database db) async {
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [0, 'Hello']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [1, 'I love You']);
    await db
        .rawInsert('INSERT INTO words (id, wordInAr) VALUES (?, ?)', [2, 'No']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [3, 'Thanks']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [4, 'Yes']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [5, 'Bed']);

    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [6, 'Engagement']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [7, 'Father']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [8, 'Grand_Father']);
    await db
        .rawInsert('INSERT INTO words (id, wordInAr) VALUES (?, ?)', [9, 'Mother']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [10, 'Party']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [11, 'Uncle']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [12, 'One']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [13, 'Two']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [14, 'Three']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [15, 'Four']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [16, 'Five']);
    await db.rawInsert(
        'INSERT INTO words (id, wordInAr) VALUES (?, ?)', [17, 'Baby']);
     }
}
