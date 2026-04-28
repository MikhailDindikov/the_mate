import 'package:get/get.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/data/mate_repos/mate_events_repo.dart';

class MateEventsController extends GetxController {
  final _eventsRepo = MateEventsRepo();
  
  List<MateEventModel> mateEvents = [];
  RxInt orderType = 0.obs;
  RxInt selMonth = DateTime.now().month.obs;

  void sortDate() {
    mateEvents.sort((a, b) {
      final aDate = DateTime(
          int.parse(a.year),
          int.parse(a.month),
          int.parse(a.day),
          int.parse(a.time.split(':')[0]),
          int.parse(a.time.split(':')[1]));
      final bDate = DateTime(
          int.parse(b.year),
          int.parse(b.month),
          int.parse(b.day),
          int.parse(b.time.split(':')[0]),
          int.parse(b.time.split(':')[1]));

      if (orderType.value == 1) {
        return aDate.compareTo(bDate);
      } else {
        return bDate.compareTo(aDate);
      }
    });

    update();
  }

  Future<void> addEvent(MateEventModel newMatePaymentModel) async {
    await _eventsRepo.addMateEvent(newMatePaymentModel);
    mateEvents = await _eventsRepo.getAllEvents(
        selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
        DateTime.now().year.toString());
    sortDate();
  }

  Future<void> updateEvent(MateEventModel newMatePaymentModel) async {
    await _eventsRepo.updateMateEvent(newMatePaymentModel);
    mateEvents = await _eventsRepo.getAllEvents(
        selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
        DateTime.now().year.toString());
    sortDate();
  }

  Future<void> deleteEvent(MateEventModel matePaymentModel) async {
    await _eventsRepo.deteleMateEvent(matePaymentModel);
    mateEvents = await _eventsRepo.getAllEvents(
        selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
        DateTime.now().year.toString());
    sortDate();
  }

  Future<void> getEvents() async {
    mateEvents = await _eventsRepo.getAllEvents(
        selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
        DateTime.now().year.toString());
    sortDate();
  }
}
