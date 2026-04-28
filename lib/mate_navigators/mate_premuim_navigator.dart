import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_premium/mate_premium_screen.dart';

class MatePremiumNavigator extends StatelessWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MatePremiumNavigator({required this.drawerKey, super.key});

  @override
  Widget build(BuildContext context) => Navigator(
        key: Get.nestedKey(5),
        initialRoute: '/premium',
        observers: [HeroController()],
        onGenerateRoute: (settings) {
          if (settings.name == '/premium') {
            return GetPageRoute<dynamic>(
              page: () => MatePremuimScreen(
                drawerKey: drawerKey,
              ),
            );
          }
          return null;
        },
      );
}
