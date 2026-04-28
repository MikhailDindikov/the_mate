import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ExpenseDonutChart extends StatelessWidget {
  final List<PieChartSectionData> sections;
  final double total;

  const ExpenseDonutChart({
    super.key,
    required this.sections,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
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
              sections: sections,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 54),
          child: Column(
            children: [
              _TotalAmount(),
              _TotalLabel(),
            ],
          ),
        ),
      ],
    );
  }
}

class _TotalAmount extends StatelessWidget {
  const _TotalAmount();

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '0', // Will be replaced with controller value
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
      );
    });
  }
}

class _TotalLabel extends StatelessWidget {
  const _TotalLabel();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Total Expenses',
      style: TextStyle(
        fontFamily: 'Sarabun',
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color.fromRGBO(142, 142, 147, 1),
        height: 1,
      ),
    );
  }
}