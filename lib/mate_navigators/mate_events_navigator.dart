import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_events.dart/mate_events.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';

class MateEventsNavigator extends StatelessWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateEventsNavigator({required this.drawerKey, super.key});

  @override
  Widget build(BuildContext context) => Navigator(
        key: Get.nestedKey(1),
        initialRoute: '/events',
        observers: [HeroController()],
        onGenerateRoute: (settings) {
          if (settings.name == '/events') {
            return GetPageRoute<dynamic>(
              page: () => MateEvents(
                drawerKey: drawerKey,
              ),
            );
          }
          return null;
        },
      );
}
