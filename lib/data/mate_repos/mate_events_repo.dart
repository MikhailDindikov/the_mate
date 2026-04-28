import 'package:sqflite/sqflite.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/mate_utils/mate_db.dart';

class MateEventsRepo {
  final matedb = MateDBHelper();

  Future<int> addMateEvent(MateEventModel mateEventModel) async {
    Database db = await matedb.database;
    int result = await db.insert('Events', mateEventModel.toMateMap());

    return result;
  }

  Future<int> deteleMateEvent(MateEventModel mateEventModel) async {
    Database db = await matedb.database;
    int result = await db.delete(
      'Events',
      where: 'id = ?',
      whereArgs: [mateEventModel.id],
    );

    return result;
  }

  Future<int> updateMateEvent(MateEventModel mateEventModel) async {
    Database db = await matedb.database;
    int result = await db.update(
      'Events',
      mateEventModel.toMateMap(),
      where: 'id = ?',
      whereArgs: [mateEventModel.id],
    );

    return result;
  }

  Future<List<MateEventModel>> getAllEvents(
    String selMonth,
    String selYear,
  ) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Events',
      where: 'month = ? and year = ?',
      distinct: true,
      whereArgs: [selMonth, selYear],
      orderBy: 'id DESC',
    );

    return mapList.map((e) => MateEventModel.fromMateMap(e)).toList();
  }

  Future<List<MateEventModel>> getAllEventsDaily(
    String selDay,
    String selMonth,
    String selYear,
  ) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Events',
      where: 'day = ? and month = ? and year = ?',
      distinct: true,
      whereArgs: [selDay, selMonth, selYear],
      orderBy: 'id DESC',
    );

    return mapList.map((e) => MateEventModel.fromMateMap(e)).toList();
  }

  Future<List<String>> getAllEventsDate(String selMonth, String selYear) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Events',
      where: 'month = ? and year = ?',
      distinct: true,
      columns: ['day'],
      whereArgs: [selMonth, selYear],
      orderBy: 'id DESC',
    );

    return mapList.map((e) => e['day'].toString()).toList();
  }
}
