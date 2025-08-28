import 'dart:math';
import 'package:get/get.dart';

class QrController extends GetxController {
  final pin = ''.obs; // 6 chiffres
  final payload = ''.obs; // contenu QR

  @override
  void onInit() {
    generate();
    super.onInit();
  }

  void generate() {
    final rnd = Random();
    pin.value = List.generate(6, (_) => rnd.nextInt(10)).join();
    payload.value =
        'MONDIALGP:${DateTime.now().millisecondsSinceEpoch}:${pin.value}';
  }
}
