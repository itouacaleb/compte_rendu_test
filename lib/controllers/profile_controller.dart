import 'package:get/get.dart';

enum Profile { requester, carrier }

class ProfileController extends GetxController {
  final selected = Profile.carrier.obs; // Valeur par défaut comme la maquette
  var selectedProfile = 'transporteur'.obs;

  void selectProfile(String profile) {
    selectedProfile.value = profile;
  }
}
