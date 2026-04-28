import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';

class MateDBHelper {
  static final _dbHelper = MateDBHelper._createInstance();

  Database? _db;

  MateDBHelper._createInstance();

  factory MateDBHelper() {
    return _dbHelper;
  }

  Future<Database> get database async {
    _db ??= await initDb();

    return _db!;
  }

  Future<Database> initDb() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, 'mate.db');

    var db = await openDatabase(path, version: 1, onCreate: _createDb);
    return db;
  }

  void _createDb(Database db, int newVersion) async {
    await db.execute(
      'CREATE TABLE Payments (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, type TEXT, amount TEXT, info TEXT, day TEXT, month TEXT, year TEXT, time TEXT, remind TEXT)',
    );
    await db.execute(
      'CREATE TABLE Events (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, type TEXT, info TEXT, day TEXT, month TEXT, year TEXT, time TEXT, remind TEXT)',
    );
    await db.execute(
      'CREATE TABLE PrivateInfo (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, note TEXT)',
    );
    await db.execute(
      'CREATE TABLE Credentials (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, note TEXT, login TEXT, pass TEXT)',
    );
  }
}
