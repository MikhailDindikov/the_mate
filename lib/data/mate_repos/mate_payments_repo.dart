import 'package:sqflite/sqflite.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/mate_utils/mate_db.dart';

class MatePaymentsRepo {
  final matedb = MateDBHelper();

  Future<int> addMatePayment(MatePaymentModel matePaymentModel) async {
    Database db = await matedb.database;
    int result = await db.insert('Payments', matePaymentModel.toMateMap());

    return result;
  }

  Future<int> deteleMatePayment(MatePaymentModel matePaymentModel) async {
    Database db = await matedb.database;
    int result = await db.delete(
      'Payments',
      where: 'id = ?',
      whereArgs: [matePaymentModel.id],
    );

    return result;
  }

  Future<int> updateMatePayment(MatePaymentModel matePaymentModel) async {
    Database db = await matedb.database;
    int result = await db.update(
      'Payments',
      matePaymentModel.toMateMap(),
      where: 'id = ?',
      whereArgs: [matePaymentModel.id],
    );

    return result;
  }

  Future<List<MatePaymentModel>> getAllPaymnets(
    String selMonth,
    String selYear,
  ) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'month = ? and year = ?',
      whereArgs: [selMonth, selYear],
      orderBy: 'id DESC',
    );

    return mapList.map((e) => MatePaymentModel.fromMateMap(e)).toList();
  }

  Future<int> getAllPaymnetsRent(String selMonth, String selYear) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'month = ? and year = ? and type = ?',
      columns: ['amount'],
      whereArgs: [selMonth, selYear, 'Rent'],
      orderBy: 'id DESC',
    );

    final list = mapList.map((e) => int.parse(e['amount'])).toList();

    if (list.isEmpty) {
      return 0;
    } else if (list.length == 1) {
      return list.first;
    } else {
      return list.reduce((a, b) => a + b);
    }
  }

  Future<int> getAllPaymnetsSalary(String selMonth, String selYear) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'month = ? and year = ? and type = ?',
      columns: ['amount'],
      whereArgs: [selMonth, selYear, 'Salary'],
      orderBy: 'id DESC',
    );

    final list = mapList.map((e) => int.parse(e['amount'])).toList();

    if (list.isEmpty) {
      return 0;
    } else if (list.length == 1) {
      return list.first;
    } else {
      return list.reduce((a, b) => a + b);
    }
  }

  Future<int> getAllPaymnetsCredit(String selMonth, String selYear) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'month = ? and year = ? and type = ?',
      columns: ['amount'],
      whereArgs: [selMonth, selYear, 'Credit'],
      orderBy: 'id DESC',
    );

    final list = mapList.map((e) => int.parse(e['amount'])).toList();

    if (list.isEmpty) {
      return 0;
    } else if (list.length == 1) {
      return list.first;
    } else {
      return list.reduce((a, b) => a + b);
    }
  }

  Future<int> getAllPaymnetsAnother(String selMonth, String selYear) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'month = ? and year = ? and type = ?',
      columns: ['amount'],
      whereArgs: [selMonth, selYear, 'Another'],
      orderBy: 'id DESC',
    );

    final list = mapList.map((e) => int.parse(e['amount'])).toList();

    if (list.isEmpty) {
      return 0;
    } else if (list.length == 1) {
      return list.first;
    } else {
      return list.reduce((a, b) => a + b);
    }
  }

  Future<List<MatePaymentModel>> getAllPaymnetsDaily(
    String selDay,
    String selMonth,
    String selYear,
  ) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'day = ? and month = ? and year = ?',
      whereArgs: [selDay, selMonth, selYear],
      orderBy: 'id DESC',
    );

    return mapList.map((e) => MatePaymentModel.fromMateMap(e)).toList();
  }

  Future<List<String>> getAllPaymnetsDate(
    String selMonth,
    String selYear,
  ) async {
    Database db = await matedb.database;
    List<Map<String, dynamic>> mapList = await db.query(
      'Payments',
      where: 'month = ? and year = ?',
      columns: ['day'],
      whereArgs: [selMonth, selYear],
      orderBy: 'id DESC',
    );

    return mapList.map((e) => e['day'].toString()).toList();
  }
}
