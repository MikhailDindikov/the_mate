import 'package:get/get.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/data/mate_repos/mate_events_repo.dart';
import 'package:the_mate/data/mate_repos/mate_payments_repo.dart';

class MateCasesController extends GetxController {
  final _paymentsRepo = MatePaymentsRepo();
  final _eventsRepo = MateEventsRepo();

  List<dynamic> mateCases = [];
  List<DateTime> mateCasesDate = [];
  RxInt orderType = 0.obs;
  Rx<DateTime> selCalDate = DateTime.now().obs;
  Rx<DateTime> selDate = DateTime.now().obs;

  Future<void> getAllCasesDates() async {
    mateCasesDate.clear();

    final paymentsDate = await _paymentsRepo.getAllPaymnetsDate(
      selCalDate.value.month < 10
          ? '0${selCalDate.value.month}'
          : selCalDate.value.month.toString(),
      selCalDate.value.year.toString(),
    );

    final eventsDate = await _eventsRepo.getAllEventsDate(
      selDate.value.month < 10
          ? '0${selCalDate.value.month}'
          : selCalDate.value.month.toString(),
      selCalDate.value.year.toString(),
    );

    paymentsDate.addAll(eventsDate);

    for (final date in paymentsDate) {
      mateCasesDate.add(
        DateTime(
          selCalDate.value.year,
          selCalDate.value.month,
          date[0] == '0' ? int.parse(date[1]) : int.parse(date),
        ),
      );
    }
    update();
  }

  Future<void> getAllCases() async {
    mateCases.clear();

    getAllCasesDates();
    final payments = await _paymentsRepo.getAllPaymnetsDaily(
      selDate.value.day < 10
          ? '0${selDate.value.day}'
          : selDate.value.day.toString(),
      selDate.value.month < 10
          ? '0${selDate.value.month}'
          : selDate.value.month.toString(),
      selDate.value.year.toString(),
    );
    final events = await _eventsRepo.getAllEventsDaily(
      selDate.value.day < 10
          ? '0${selDate.value.day}'
          : selDate.value.day.toString(),
      selDate.value.month < 10
          ? '0${selDate.value.month}'
          : selDate.value.month.toString(),
      selDate.value.year.toString(),
    );
    mateCases.addAll(payments);
    mateCases.addAll(events);
    sortDate();
  }

  void sortDate() {
    mateCases.sort((a, b) {
      final aDate = DateTime(
        int.parse(a.year),
        int.parse(a.month),
        int.parse(a.day),
        int.parse(a.time.split(':')[0]),
        int.parse(a.time.split(':')[1]),
      );
      final bDate = DateTime(
        int.parse(b.year),
        int.parse(b.month),
        int.parse(b.day),
        int.parse(b.time.split(':')[0]),
        int.parse(b.time.split(':')[1]),
      );

      if (orderType.value == 1) {
        return aDate.compareTo(bDate);
      } else {
        return bDate.compareTo(aDate);
      }
    });

    update();
  }

  Future<void> addPaymnet(MatePaymentModel newMatePaymentModel) async {
    await _paymentsRepo.addMatePayment(newMatePaymentModel);
    await getAllCases();
  }

  Future<void> updatePaymnet(MatePaymentModel newMatePaymentModel) async {
    await _paymentsRepo.updateMatePayment(newMatePaymentModel);
    await getAllCases();
  }

  Future<void> deletePaymnet(MatePaymentModel matePaymentModel) async {
    await _paymentsRepo.deteleMatePayment(matePaymentModel);
    await getAllCases();
  }

  Future<void> addEvent(MateEventModel newMatePaymentModel) async {
    await _eventsRepo.addMateEvent(newMatePaymentModel);

    await getAllCases();
  }

  Future<void> updateEvent(MateEventModel newMatePaymentModel) async {
    await _eventsRepo.updateMateEvent(newMatePaymentModel);
    await getAllCases();
  }

  Future<void> deleteEvent(MateEventModel matePaymentModel) async {
    await _eventsRepo.deteleMateEvent(matePaymentModel);
    await getAllCases();
  }
}
