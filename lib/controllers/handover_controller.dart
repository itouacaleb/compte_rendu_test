import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class HandoverController extends GetxController {
  final pickedFile = Rx<File?>(null);
  final _picker = ImagePicker();

  Future<void> takePhoto() async {
    final x =
        await _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (x != null) pickedFile.value = File(x.path);
  }

  void clear() => pickedFile.value = null;
}
