// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart' as cup;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:the_mate/mate_navigators/mate_calculator_navigator.dart';
import 'package:the_mate/mate_navigators/mate_calendar_navigator.dart';
import 'package:the_mate/mate_navigators/mate_events_navigator.dart';
import 'package:the_mate/mate_navigators/mate_payments_navigator.dart';
import 'package:the_mate/mate_navigators/mate_premuim_navigator.dart';
import 'package:the_mate/mate_navigators/mate_summary_navigator.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_drawer.dart';
import 'package:the_mate/mate_ui/widgets/mate_cupertino_tab.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';

class MateMainScreen extends StatefulWidget {
  const MateMainScreen({super.key});

  @override
  State<MateMainScreen> createState() => _MateMainScreenState();
}

class _MateMainScreenState extends State<MateMainScreen> {
  @override
  Widget build(BuildContext context) {
    final mateController = CupertinoTabController();
    
    final GlobalKey<InnerDrawerState> innerDrawerKey =
        GlobalKey<InnerDrawerState>();

    return PopScope(
      canPop: false,
      child: InnerDrawer(
        key: innerDrawerKey,
        rightChild: SizedBox(width: 270, child: MateDrawer()),
        leftChild: null,
        proportionalChildArea: true,
        swipe: false,
        scaffold: CupertinoTabScaffold(
          controller: mateController,
          backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
          tabBar: cup.CupertinoTabBar(
            height: 83,
            onTap: (index) {
            },
            backgroundColor: const Color.fromRGBO(12, 12, 12, 1),
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/payments_mate.svg',
                    color: const Color.fromRGBO(255, 219, 39, 1),
                  ),
                ),
                icon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/payments_mate.svg',
                    color: const Color.fromRGBO(111, 111, 116, 1),
                  ),
                ),
              ),
              BottomNavigationBarItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/events_mate.svg',
                    color: const Color.fromRGBO(255, 219, 39, 1),
                  ),
                ),
                icon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/events_mate.svg',
                    color: const Color.fromRGBO(111, 111, 116, 1),
                  ),
                ),
              ),
              BottomNavigationBarItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/calendar_mate.svg',
                    color: const Color.fromRGBO(255, 219, 39, 1),
                  ),
                ),
                icon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/calendar_mate.svg',
                    color: const Color.fromRGBO(111, 111, 116, 1),
                  ),
                ),
              ),
              BottomNavigationBarItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/summary_mate.svg',
                    color: const Color.fromRGBO(255, 219, 39, 1),
                  ),
                ),
                icon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/summary_mate.svg',
                    color: const Color.fromRGBO(111, 111, 116, 1),
                  ),
                ),
              ),
              BottomNavigationBarItem(
                activeIcon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/calculator_mate.svg',
                    color: const Color.fromRGBO(255, 219, 39, 1),
                  ),
                ),
                icon: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: SvgPicture.asset(
                    'assets/icons/calculator_mate.svg',
                    color: const Color.fromRGBO(111, 111, 116, 1),
                  ),
                ),
              ),
              // BottomNavigationBarItem(
              //   activeIcon: Padding(
              //     padding: const EdgeInsets.only(top: 4),
              //     child: SvgPicture.asset(
              //       'assets/icons/premium_mate.svg',
              //       color: const Color.fromRGBO(255, 219, 39, 1),
              //     ),
              //   ),
              //   icon: Padding(
              //     padding: const EdgeInsets.only(top: 4),
              //     child: SvgPicture.asset(
              //       'assets/icons/premium_mate.svg',
              //       color: const Color.fromRGBO(111, 111, 116, 1),
              //     ),
              //   ),
              // ),
            ],
          ),
          tabBuilder: (ctx, index) => Builder(
            builder: (ctx) {
              switch (index) {
                case 0:
                  return cup.CupertinoTabView(
                    builder: (context) => cup.CupertinoPageScaffold(
                      child: MatePaymentsNavigator(drawerKey: innerDrawerKey),
                    ),
                  );
                case 1:
                  return cup.CupertinoTabView(
                    builder: (context) => cup.CupertinoPageScaffold(
                      child: MateEventsNavigator(drawerKey: innerDrawerKey),
                    ),
                  );
                case 2:
                  return cup.CupertinoTabView(
                    builder: (context) => cup.CupertinoPageScaffold(
                      child: MateCalendarNavigator(drawerKey: innerDrawerKey),
                    ),
                  );
                case 3:
                  return cup.CupertinoTabView(
                    builder: (context) => cup.CupertinoPageScaffold(
                      child: MateSummaryNavigator(drawerKey: innerDrawerKey),
                    ),
                  );
                case 4:
                  return cup.CupertinoTabView(
                    builder: (context) => cup.CupertinoPageScaffold(
                      child: MateCalculatorNavigator(drawerKey: innerDrawerKey),
                    ),
                  );
                // case 5:
                //   return cup.CupertinoTabView(
                //     builder: (context) => cup.CupertinoPageScaffold(
                //       child: MatePremiumNavigator(drawerKey: innerDrawerKey),
                //     ),
                //   );
                default:
                  return cup.CupertinoTabView(
                    builder: (context) =>
                        cup.CupertinoPageScaffold(child: Container()),
                  );
              }
            },
          ),
        ),
      ),
    );
  }
}
