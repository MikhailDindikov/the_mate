import 'package:apphud/apphud.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_mate/mate_binds.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_main/mate_main_screen.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_preview/mate_preview_screen.dart';

class MateStart {
  static late bool mateStartDemo;

  static Future<void> init() async {
    final profShar = await SharedPreferences.getInstance();
    mateStartDemo = profShar.getBool('mateStartDemo') ?? true;
  }

  static Future<void> mateDemoStop() async {
    final profShar = await SharedPreferences.getInstance();
    profShar.setBool('mateStartDemo', false);
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //await Apphud.start(apiKey: 'app_wWtgMo58CvotqY6VeKbUQKxHAABdRc');
  await MateStart.init();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MateApp());
}

class MateApp extends StatelessWidget {
  const MateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: MateBinds(),
      title: 'Mate Offer',
      theme: ThemeData(
        fontFamily: 'Sarabun',
        useMaterial3: false,
      ),
      home: MateStart.mateStartDemo
          ? MatePreviewScreen()
          : const MateMainScreen(),
    );
  }
}
