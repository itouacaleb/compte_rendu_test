// controllers/photo_controller.dart
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class PhotoController extends GetxController {
  final RxString selectedImagePath = ''.obs;

  Future<void> getImage(ImageSource imageSource) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: imageSource);

      if (pickedFile != null) {
        selectedImagePath.value = pickedFile.path;
      } else {
        Get.snackbar('Annulé', 'Aucune image sélectionnée');
      }
    } catch (e) {
      Get.snackbar('Erreur', 'Impossible de sélectionner une image: $e');
    }
  }
}
