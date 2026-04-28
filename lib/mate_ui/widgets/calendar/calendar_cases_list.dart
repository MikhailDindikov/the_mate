import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_events_controller.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';
import 'package:the_mate/mate_controllers/mate_summary_controller.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_events.dart/mate_events_card.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_payments/mate_payment_card.dart';

class CalendarCasesList extends StatelessWidget {
  final VoidCallback onUpdatePayment;
  final VoidCallback onUpdateEvent;

  const CalendarCasesList({
    super.key,
    required this.onUpdatePayment,
    required this.onUpdateEvent,
  });

  @override
  Widget build(BuildContext context) {
    final casesCt = Get.find<MateCasesController>();
    final paymentsCt = Get.find<MatePaymentsController>();
    final eventsCt = Get.find<MateEventsController>();
    final summaryCt = Get.find<MateSummaryController>();

    return Obx(() {
      if (casesCt.mateCases.isEmpty) {
        return const SizedBox.shrink();
      }

      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 90),
        itemCount: casesCt.mateCases.length,
        itemBuilder: (context, index) {
          final item = casesCt.mateCases[index];
          
          if (item is MatePaymentModel) {
            return MatePaymentCard(
              matePaymentModel: item,
              onUpdate: onUpdatePayment,
              onDelete: () {
                casesCt.deletePaymnet(item);
                paymentsCt.getPayments();
                summaryCt.getSummary();
              },
            );
          } else if (item is MateEventModel) {
            return MateEventCard(
              mateEventModel: item,
              onUpdate: onUpdateEvent,
              onDelete: () {
                casesCt.deleteEvent(item);
                eventsCt.getEvents();
              },
            );
          }
          return const SizedBox.shrink();
        },
        separatorBuilder: (context, index) => const SizedBox(height: 7),
      );
    });
  }
}