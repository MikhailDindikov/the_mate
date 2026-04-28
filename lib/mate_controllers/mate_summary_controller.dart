import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/data/mate_repos/mate_payments_repo.dart';

class MateSummaryController extends GetxController {
  final _paymentsRepo = MatePaymentsRepo();
  
  List<MatePaymentModel> matePayments = [];
  List<PieChartSectionData> mateCharts = [];
  int all = 0;
  Rx<DateTime> selDate = DateTime.now().obs;
  int rent = 0;
  int salary = 0;
  int credit = 0;
  int another = 0;

  Future<void> nextDate() async {
    selDate.value = DateTime(
      selDate.value.month == 12 ? selDate.value.year + 1 : selDate.value.year,
      selDate.value.month == 12 ? 1 : selDate.value.month + 1,
      selDate.value.day,
    );
    
    await getSummary();
  }

  Future<void> prevDate() async {
    selDate.value = DateTime(
      selDate.value.month == 1 ? selDate.value.year - 1 : selDate.value.year,
      selDate.value.month == 1 ? 12 : selDate.value.month - 1,
      selDate.value.day,
    );

    mateCharts.clear();
    update();
    await getSummary();
  }

  Future<void> getSummary() async {
    matePayments = await _paymentsRepo.getAllPaymnets(
        selDate.value.month < 10
            ? '0${selDate.value.month}'
            : selDate.value.month.toString(),
        selDate.value.year.toString());

    rent = await _paymentsRepo.getAllPaymnetsRent(
        selDate.value.month < 10
            ? '0${selDate.value.month}'
            : selDate.value.month.toString(),
        selDate.value.year.toString());
    salary = await _paymentsRepo.getAllPaymnetsSalary(
        selDate.value.month < 10
            ? '0${selDate.value.month}'
            : selDate.value.month.toString(),
        selDate.value.year.toString());
    credit = await _paymentsRepo.getAllPaymnetsCredit(
        selDate.value.month < 10
            ? '0${selDate.value.month}'
            : selDate.value.month.toString(),
        selDate.value.year.toString());
    another = await _paymentsRepo.getAllPaymnetsAnother(
        selDate.value.month < 10
            ? '0${selDate.value.month}'
            : selDate.value.month.toString(),
        selDate.value.year.toString());

    all = rent + salary + another + credit;

    mateCharts = [
      PieChartSectionData(
        showTitle: false,
        color: Color.fromRGBO(11, 220, 243, 1),
        value: all == 0 ? 0 : (salary / all) * 100,
        radius: 74,
      ),
      PieChartSectionData(
        showTitle: false,
        color: Color.fromRGBO(26, 174, 0, 1),
        value: all == 0 ? 0 : (rent / all) * 100,
        radius: 74,
      ),
      PieChartSectionData(
        showTitle: false,
        color: Color.fromRGBO(243, 143, 21, 1),
        value: all == 0 ? 0 : (credit / all) * 100,
        radius: 74,
      ),
      PieChartSectionData(
        showTitle: false,
        color: Color.fromRGBO(255, 26, 114, 1),
        value: all == 0 ? 0 : (another / all) * 100,
        radius: 74,
      ),
    ];

    update();
  }
}
