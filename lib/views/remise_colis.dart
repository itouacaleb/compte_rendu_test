// views/remise_colis.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:mondialgp/controllers/photo_controller.dart';
import 'package:mondialgp/widgets/bouton.dart';
import 'package:mondialgp/widgets/picturesButton.dart';

class RemiseColis extends StatelessWidget {
  final PhotoController photoController = Get.put(PhotoController());

  RemiseColis({Key? key}) : super(key: key);

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: Get.context!,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Galerie'),
                onTap: () {
                  photoController.getImage(ImageSource.gallery);
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Appareil photo'),
                onTap: () {
                  photoController.getImage(ImageSource.camera);
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Remise du colis',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: const Color(0xff00103F),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.all(20),
                  width: double.infinity, // prend toute la largeur
                  decoration: BoxDecoration(
                    color: Colors.white, // fond blanc
                    border: Border.all(
                      color: const Color(0xffCFD9E8), // bordure bleue
                      width: 1,
                    ),
                    borderRadius:
                        BorderRadius.circular(12), // coins arrondis (optionnel)
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Expéditeur du colis",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: const Color(0xff00103F),
                          )),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 10,
                            children: [
                              // Icône de l'avion
                              ClipRRect(
                                borderRadius: BorderRadius.circular(40),
                                child: Image.asset(
                                  'assets/images/femme.png',
                                  width: 53, // fixe seulement la largeur
                                  fit: BoxFit.contain,
                                ),
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment
                                    .spaceBetween, // espace entre les éléments
                                children: [
                                  Column(
                                    spacing: 5,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Clara Bernard",
                                          style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16,
                                            color: const Color(0xff00103F),
                                          )),
                                    ],
                                  ),
                                  //bouton message
                                ],
                              )
                            ],
                          ),
                          const Icon(Icons.expand_more),
                        ],
                      )
                    ],
                  )),
              // ... (votre contenu existant pour l'expéditeur)

              const SizedBox(height: 16),
              Container(
                height: 497,
                padding: const EdgeInsets.all(30),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color(0xffCFD9E8),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Obx(() => photoController.selectedImagePath.value != ''
                    ? Column(
                        children: [
                          Image.file(
                            File(photoController.selectedImagePath.value),
                            fit: BoxFit.cover,
                            height: 400,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _showImagePickerOptions,
                            child: const Text('Changer la photo'),
                          ),
                        ],
                      )
                    : Center(
                        // <-- pour éviter qu’il s’étire
                        child: PhotoButton(
                          onPressed: _showImagePickerOptions,
                        ),
                      )),
              ),
              const SizedBox(height: 18),
              // Dans RemiseColis, modifiez le bouton Suivant
              builtButton(
                context,
                'Suivant',
                () {
                  // Vérifier si une photo a été sélectionnée
                  if (photoController.selectedImagePath.value.isEmpty) {
                    Get.snackbar(
                        'Attention', 'Veuillez prendre une photo du colis',
                        snackPosition: SnackPosition.BOTTOM);
                  } else {
                    // Naviguer vers la page suivante
                    Get.toNamed(AppRoutes.remiseProduitSuite);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
