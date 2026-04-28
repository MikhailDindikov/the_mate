import 'package:get/get.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/data/mate_repos/mate_payments_repo.dart';

class MatePaymentsController extends GetxController {
  final _paymentsRepo = MatePaymentsRepo();

  List<MatePaymentModel> matePayments = [];
  RxInt orderType = 0.obs;
  RxInt selMonth = DateTime.now().month.obs;

  void sortDate() {
    matePayments.sort((a, b) {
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
    matePayments = await _paymentsRepo.getAllPaymnets(
      selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
      DateTime.now().year.toString(),
    );
    sortDate();
  }

  Future<void> updatePaymnet(MatePaymentModel newMatePaymentModel) async {
    await _paymentsRepo.updateMatePayment(newMatePaymentModel);
    matePayments = await _paymentsRepo.getAllPaymnets(
      selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
      DateTime.now().year.toString(),
    );
    sortDate();
  }

  Future<void> deletePaymnet(MatePaymentModel matePaymentModel) async {
    await _paymentsRepo.deteleMatePayment(matePaymentModel);
    matePayments = await _paymentsRepo.getAllPaymnets(
      selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
      DateTime.now().year.toString(),
    );
    sortDate();
  }

  Future<void> getPayments() async {
    matePayments = await _paymentsRepo.getAllPaymnets(
      selMonth.value < 10 ? '0${selMonth.value}' : selMonth.value.toString(),
      DateTime.now().year.toString(),
    );
    sortDate();
  }
}
