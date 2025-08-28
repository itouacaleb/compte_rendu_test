import 'package:get/get.dart';
import '../data/models/announcement.dart';

class StatusController extends GetxController {
  final status = ShipmentStatus.toPrepare.obs;

  void setFrom(ShipmentStatus s) => status.value = s;

  void next() {
    switch (status.value) {
      case ShipmentStatus.toPrepare:
        status.value = ShipmentStatus.inTransit;
        break;
      case ShipmentStatus.inTransit:
        status.value = ShipmentStatus.delivered;
        break;
      case ShipmentStatus.delivered:
        break;
    }
  }
}
