import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calendar/mate_calendar_screen.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';

class MateCalendarNavigator extends StatelessWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateCalendarNavigator({required this.drawerKey, super.key});

  @override
  Widget build(BuildContext context) => Navigator(
        key: Get.nestedKey(2),
        initialRoute: '/calendar',
        observers: [HeroController()],
        onGenerateRoute: (settings) {
          if (settings.name == '/calendar') {
            return GetPageRoute<dynamic>(
              page: () => MateCalendarScreen(
                drawerKey: drawerKey,
              ),
            );
          }
          return null;
        },
      );
}
