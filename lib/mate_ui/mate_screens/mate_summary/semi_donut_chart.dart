import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/summary/month_selector.dart';
import 'package:the_mate/mate_ui/widgets/summary/expense_summary_card.dart';
import 'package:the_mate/mate_ui/widgets/summary/payment_update_dialog.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_payments/mate_payment_card.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';
import 'package:the_mate/mate_controllers/mate_summary_controller.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';

class SemiDonutChart extends StatefulWidget {
  const SemiDonutChart({super.key});

  @override
  State<SemiDonutChart> createState() => _SemiDonutChartState();
}

class _SemiDonutChartState extends State<SemiDonutChart> {
  final summaryCt = Get.find<MateSummaryController>();
  final paymentsCt = Get.find<MatePaymentsController>();
  final casesCt = Get.find<MateCasesController>();

  void _updatePayment(MatePaymentModel matePaymentModel) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => PaymentUpdateDialog(
        matePaymentModel: matePaymentModel,
        onUpdate: () {
          casesCt.getAllCases();
          casesCt.getAllCasesDates();
          summaryCt.getSummary();
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      summaryCt.getSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: summaryCt,
      builder: (_) {
        return Column(
          children: [
            const SizedBox(height: 40),
            MonthSelector(
              selectedDate: summaryCt.selDate,
              onPrevious: summaryCt.prevDate,
              onNext: summaryCt.nextDate,
            ),
            const SizedBox(height: 40),
            _buildDonutChart(),
            const SizedBox(height: 20),
            _buildExpenseSummary(),
            const SizedBox(height: 20),
            _buildExpensesHistory(),
          ],
        );
      },
    );
  }

  Widget _buildDonutChart() {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 60),
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: Get.width - 60,
                height: (Get.width - 30) / 2,
                child: PieChart(
                  swapAnimationDuration: Duration.zero,
                  PieChartData(
                    sectionsSpace: 4,
                    startDegreeOffset: 180,
                    centerSpaceRadius: 90,
                    sections: summaryCt.mateCharts
                      ..add(
                        PieChartSectionData(
                          showTitle: false,
                          color: Colors.transparent,
                          value: 100,
                          radius: 74,
                        ),
                      ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 54),
                child: Column(
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: summaryCt.all.toString(),
                            style: const TextStyle(
                              fontFamily: 'Sarabun',
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
                              color: Color.fromRGBO(245, 247, 248, 1),
                              height: 1,
                            ),
                          ),
                          const TextSpan(
                            text: '\$',
                            style: TextStyle(
                              fontFamily: 'Sarabun',
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color.fromRGBO(245, 247, 248, 1),
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      'Total Expenses',
                      style: TextStyle(
                        fontFamily: 'Sarabun',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(142, 142, 147, 1),
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExpenseSummary() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: IntrinsicHeight(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ExpenseSummaryRow(
                salary: summaryCt.salary.toDouble(),
                rent: summaryCt.rent.toDouble(),
                credit: summaryCt.credit.toDouble(),
                another: summaryCt.another.toDouble(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpensesHistory() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Expenses History',
            style: TextStyle(
              fontFamily: 'Sarabun',
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(255, 255, 255, 1),
            ),
          ),
          const SizedBox(height: 10),
          if (summaryCt.matePayments.isEmpty)
            const SizedBox()
          else
            Column(
              children: List.generate(
                summaryCt.matePayments.length,
                (index) => Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 10),
                  child: MatePaymentCard(
                    matePaymentModel: summaryCt.matePayments[index],
                    onUpdate: () => _updatePayment(summaryCt.matePayments[index]),
                    onDelete: () {
                      paymentsCt.deletePaymnet(paymentsCt.matePayments[index]);
                      casesCt.getAllCases();
                      casesCt.getAllCasesDates();
                      summaryCt.getSummary();
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
