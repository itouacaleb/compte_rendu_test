// global_binding.dart
import 'package:get/get.dart';
import 'package:mondialgp/controllers/photo_controller.dart';
import 'package:mondialgp/controllers/profile_controller.dart';
import 'package:mondialgp/controllers/qr_controller.dart';

class GlobalBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QrController>(() => QrController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<PhotoController>(() => PhotoController());
  }
}