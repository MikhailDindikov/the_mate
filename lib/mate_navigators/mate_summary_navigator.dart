import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_summary/mate_summary_screen.dart';

class MateSummaryNavigator extends StatelessWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateSummaryNavigator({required this.drawerKey, super.key});

  @override
  Widget build(BuildContext context) => Navigator(
        key: Get.nestedKey(3),
        initialRoute: '/summary',
        observers: [HeroController()],
        onGenerateRoute: (settings) {
          if (settings.name == '/summary') {
            return GetPageRoute<dynamic>(
              page: () => MateSummaryScreen(
                drawerKey: drawerKey,
              ),
            );
          }
          return null;
        },
      );
}
