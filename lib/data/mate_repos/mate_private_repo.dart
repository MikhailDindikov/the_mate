import 'package:sqflite/sqflite.dart';
import 'package:the_mate/data/mate_models/mate_private_model.dart';
import 'package:the_mate/mate_utils/mate_db.dart';

class MatePrivateRepo {
  final matedb = MateDBHelper();

  Future<int> addMatePrivate(MatePrivateModel matePrivateModel) async {
    Database db = await matedb.database;
    int result = await db.insert('PrivateInfo', matePrivateModel.toMateMap());

    return result;
  }

  Future<int> deteleMatePrivate(MatePrivateModel matePrivateModel) async {
    Database db = await matedb.database;
    int result = await db.delete(
      'PrivateInfo',
      where: 'id = ?',
      whereArgs: [matePrivateModel.id],
    );

    return result;
  }

  Future<int> updateMatePrivate(MatePrivateModel matePrivateModel) async {
    Database db = await matedb.database;
    int result = await db.update(
      'PrivateInfo',
      matePrivateModel.toMateMap(),
      where: 'id = ?',
      whereArgs: [matePrivateModel.id],
    );

    return result;
  }

  Future<List<MatePrivateModel>> getAllPrivates() async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'PrivateInfo',
      orderBy: 'id DESC',
    );

    return mapList.map((e) => MatePrivateModel.fromMateMap(e)).toList();
  }
}
