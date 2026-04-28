import 'package:get/get.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_events_controller.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';
import 'package:the_mate/mate_controllers/mate_private_controller.dart';
import 'package:the_mate/mate_controllers/mate_profile_controller.dart';
import 'package:the_mate/mate_controllers/mate_summary_controller.dart';

class MateBinds extends Bindings {
  @override
  void dependencies() {
    Get.put(MateProfileController());
    Get.put(MatePaymentsController());
    Get.put(MateEventsController());
    Get.put(MateCasesController());
    Get.put(MateSummaryController());
    Get.put(MatePrivateController());
  }
}
