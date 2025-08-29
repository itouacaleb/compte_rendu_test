import 'dart:math';
import 'package:get/get.dart';

class QrController extends GetxController {
  final pin = ''.obs;
  final payload = ''.obs;

  @override
  void onInit() {
    generate();
    super.onInit();
  }

  void generate() {
    final rnd = Random();
    pin.value = List.generate(6, (_) => rnd.nextInt(10)).join();
    payload.value = 'MONDIALGP-DELIVERY:${pin.value}';
  }

  void reset() {
    generate();
  }
}
