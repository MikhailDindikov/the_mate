import 'package:flutter/material.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_summary/semi_donut_chart.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_appbar.dart';

class MateSummaryScreen extends StatefulWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateSummaryScreen({required this.drawerKey, super.key});

  @override
  State<MateSummaryScreen> createState() => _MateSummaryScreenState();
}

class _MateSummaryScreenState extends State<MateSummaryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
      appBar: mateAppBar(widget.drawerKey),  body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          const Align(
            alignment: Alignment.center,
            child: Text(
              'Financial Summary',
              style: TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(245, 247, 248, 1),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(child: SingleChildScrollView(child: SemiDonutChart())),
        ],
      ),
    );
  }
}
