import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_appbar.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calculator/mate_calculator_credit_page.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calculator/mate_calculator_deposit_page.dart';
import 'package:the_mate/mate_ui/widgets/custom_sliding_segment_control.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';

class MateCalculatorScreen extends StatefulWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateCalculatorScreen({required this.drawerKey, super.key});

  @override
  State<MateCalculatorScreen> createState() => _MateCalculatorScreenState();
}

class _MateCalculatorScreenState extends State<MateCalculatorScreen> {
  RxInt curSlide = 1.obs;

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
              'Financial Calculators',
              style: TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(245, 247, 248, 1),
              ),
            ),
          ),
          const SizedBox(
            height: 27,
          ),
          CustomSlidingSegmentedControl(
            innerPadding: EdgeInsets.zero,
            padding: 20,
            height: 48,
            children: {
              1: Padding(
                padding:
                    EdgeInsets.only(left: 20, top: 8, right: 20, bottom: 10),
                child: Obx(
                  () => Text(
                    'Credit',
                    style: TextStyle(
                      fontFamily: 'Sarabun',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: curSlide.value == 1
                          ? Color.fromRGBO(36, 36, 36, 1)
                          : Color.fromRGBO(142, 142, 147, 1),
                    ),
                  ),
                ),
              ),
              2: Padding(
                padding:
                    EdgeInsets.only(left: 20, top: 8, right: 20, bottom: 10),
                child: Obx(
                  () => Text(
                    'Deposit',
                    style: TextStyle(
                      fontFamily: 'Sarabun',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: curSlide.value == 2
                          ? Color.fromRGBO(36, 36, 36, 1)
                          : Color.fromRGBO(142, 142, 147, 1),
                    ),
                  ),
                ),
              ),
            },
            decoration: BoxDecoration(
              color: Color.fromRGBO(142, 142, 147, 0.25),
              borderRadius: BorderRadius.circular(200),
            ),
            thumbDecoration: BoxDecoration(
              color: Color.fromRGBO(255, 219, 39, 1),
              borderRadius: BorderRadius.circular(200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .3),
                  blurRadius: 4.0,
                  spreadRadius: 1.0,
                  offset: Offset(
                    0.0,
                    2.0,
                  ),
                ),
              ],
            ),
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInToLinear,
            onValueChanged: (value) {
              curSlide.value = value;
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Obx(
                    () => IndexedStack(
                      index: (curSlide.value - 1).obs.value,
                      children: [
                        MateCaculatorCreditPage(),
                        MateCaculatorDepositPage(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

