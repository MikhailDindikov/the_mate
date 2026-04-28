import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_payments/mate_payments.dart';

class MatePaymentsNavigator extends StatelessWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MatePaymentsNavigator({required this.drawerKey, super.key});

  @override
  Widget build(BuildContext context) => Navigator(
        key: Get.nestedKey(0),
        initialRoute: '/payments',
        observers: [HeroController()],
        onGenerateRoute: (settings) {
          if (settings.name == '/payments') {
            return GetPageRoute<dynamic>(
              page: () => MatePayments(
                drawerKey: drawerKey,
              ),
            );
          }
          return null;
        },
      );
}
