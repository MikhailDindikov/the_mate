import 'package:sqflite/sqflite.dart';
import 'package:the_mate/data/mate_models/mate_credential_model.dart';
import 'package:the_mate/mate_utils/mate_db.dart';

class MateCredentialsRepo {
  final matedb = MateDBHelper();

  Future<int> addMateCredentail(MateCredentailModel mateCredentailModel) async {
    Database db = await matedb.database;
    int result = await db.insert(
      'Credentials',
      mateCredentailModel.toMateMap(),
    );

    return result;
  }

  Future<int> deteleMateCredentail(
    MateCredentailModel mateCredentailModel,
  ) async {
    Database db = await matedb.database;
    int result = await db.delete(
      'Credentials',
      where: 'id = ?',
      whereArgs: [mateCredentailModel.id],
    );

    return result;
  }

  Future<int> updateMateCredentail(
    MateCredentailModel mateCredentailModel,
  ) async {
    Database db = await matedb.database;
    int result = await db.update(
      'Credentials',
      mateCredentailModel.toMateMap(),
      where: 'id = ?',
      whereArgs: [mateCredentailModel.id],
    );

    return result;
  }

  Future<List<MateCredentailModel>> getAllCredentials() async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Credentials',
      orderBy: 'id DESC',
    );

    return mapList.map((e) => MateCredentailModel.fromMateMap(e)).toList();
  }
}
