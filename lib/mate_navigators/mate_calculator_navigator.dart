import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calculator/mate_caculator_screen.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calculator/mate_credit_detail.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calculator/mate_deposit_detail.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';

class MateCalculatorNavigator extends StatelessWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateCalculatorNavigator({required this.drawerKey, super.key});

  @override
  Widget build(BuildContext context) => Navigator(
        key: Get.nestedKey(4),
        initialRoute: '/calculator',
        observers: [HeroController()],
        onGenerateRoute: (settings) {
          if (settings.name == '/calculator') {
            return GetPageRoute<dynamic>(
              page: () => MateCalculatorScreen(
                drawerKey: drawerKey,
              ),
            );
          } else if (settings.name == '/calculator/credit_detal') {
            return GetPageRoute<dynamic>(
              page: () => MateCreditDetail(
                drawerKey: drawerKey,
                allSum: num.parse(
                    (settings.arguments! as Map<String, dynamic>)['allSum']
                        .toString()).toInt(),
                percent: double.parse(
                    (settings.arguments! as Map<String, dynamic>)['percent']
                        .toString()),
                months: num.parse(
                    (settings.arguments! as Map<String, dynamic>)['months']
                        .toString()).toInt(),
              ),
            );
          } else if (settings.name == '/calculator/deposit_detal') {
            return GetPageRoute<dynamic>(
              page: () => MateDepositDetail(
                drawerKey: drawerKey,
                isYear: bool.parse(
                    (settings.arguments! as Map<String, dynamic>)['isYear']
                        .toString()),
                deposit: num.parse(
                    (settings.arguments! as Map<String, dynamic>)['deposit']
                        .toString()).toInt(),
                months: num.parse(
                    (settings.arguments! as Map<String, dynamic>)['months']
                        .toString()).toInt(),
                percents: double.parse(
                    (settings.arguments! as Map<String, dynamic>)['percent']
                        .toString()),
              ),
            );
          }
          return null;
        },
      );
}
