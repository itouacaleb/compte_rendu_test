import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class PhotoController extends GetxController {
  var selectedImagePath = ''.obs;
  var selectedImageFile = Rx<File?>(null);

  Future<void> getImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImagePath.value = pickedFile.path;
      selectedImageFile.value = File(pickedFile.path);
    }
  }

  void clearImage() {
    selectedImagePath.value = '';
    selectedImageFile.value = null;
  }
}
