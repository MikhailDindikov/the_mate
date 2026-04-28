import 'package:get/get.dart';
import 'package:the_mate/data/mate_models/mate_credential_model.dart';
import 'package:the_mate/data/mate_models/mate_private_model.dart';
import 'package:the_mate/data/mate_repos/mate_credentials_repo.dart';
import 'package:the_mate/data/mate_repos/mate_private_repo.dart';

class MatePrivateController extends GetxController {
  final _privatesRepo = MatePrivateRepo();
  final _credentialsRepo = MateCredentialsRepo();

  List<dynamic> matePrivates = [];

  Future<void> getAllPrivates() async {
    matePrivates.clear();

    final payments = await _privatesRepo.getAllPrivates();
    final events = await _credentialsRepo.getAllCredentials();
    matePrivates.addAll(payments);
    matePrivates.addAll(events);
    matePrivates.sort((a, b) => a.id.compareTo(b.id));

    update();
  }

  Future<void> addPrivate(MatePrivateModel newMatePrivateModel) async {
    await _privatesRepo.addMatePrivate(newMatePrivateModel);
    await getAllPrivates();
  }

  Future<void> updatePrivate(MatePrivateModel newMatePrivateModel) async {
    await _privatesRepo.updateMatePrivate(newMatePrivateModel);
    await getAllPrivates();
  }

  Future<void> deletePrivate(MatePrivateModel matePrivateModel) async {
    await _privatesRepo.deteleMatePrivate(matePrivateModel);
    await getAllPrivates();
  }

  Future<void> addCredentail(MateCredentailModel newMateCredentailModel) async {
    await _credentialsRepo.addMateCredentail(newMateCredentailModel);
    await getAllPrivates();
  }

  Future<void> updateCredentail(
    MateCredentailModel newMateCredentailModel,
  ) async {
    await _credentialsRepo.updateMateCredentail(newMateCredentailModel);
    await getAllPrivates();
  }

  Future<void> deleteCredentail(
    MateCredentailModel newMateCredentailModel,
  ) async {
    await _credentialsRepo.deteleMateCredentail(newMateCredentailModel);
    await getAllPrivates();
  }
}
