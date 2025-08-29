import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mondialgp/controllers/photo_controller.dart';
import 'package:mondialgp/controllers/qr_controller.dart';
import 'package:mondialgp/widgets/bouton.dart';
import 'package:mondialgp/widgets/remise%20colis/picturesButton.dart';
import 'generate_code_view.dart';

class RemiseColis extends StatelessWidget {
  final PhotoController photoController = Get.find<PhotoController>();
  final QrController qrController = Get.find<QrController>();

  RemiseColis({Key? key}) : super(key: key);

  void _showImagePickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library, color: Color(0xff2248B9)),
                title: const Text('Galerie'),
                onTap: () {
                  photoController.getImage(ImageSource.gallery);
                  Get.back();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera, color: Color(0xff2248B9)),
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
          onPressed: () {
            photoController.clearImage();
            Get.back();
          },
        ),
        title: Text(
          'Remise du colis',
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: const Color(0xff00103F)),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Carte expéditeur
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: const Color(0xffCFD9E8), width: 1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Expéditeur du colis",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: const Color(0xff00103F))),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(40),
                              child: Image.asset(
                                'assets/images/femme.png',
                                width: 53,
                                height: 53,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Clara Bernard",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16,
                                        color: const Color(0xff00103F))),
                                const SizedBox(height: 4),
                                Text("Vêtements, cosmétiques",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                        color: Colors.grey)),
                              ],
                            ),
                          ],
                        ),
                        const Icon(Icons.expand_more, color: Colors.grey),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Instructions
              Text("Prenez une photo du colis",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: const Color(0xff00103F))),
              const SizedBox(height: 8),
              Text("Assurez-vous que le colis est bien visible sur la photo",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Colors.grey)),
              const SizedBox(height: 16),
              
              // Container pour l'image
              Obx(() => Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xffF8F9FD),
                  border: Border.all(
                    color: photoController.selectedImagePath.value != '' 
                      ? Colors.transparent 
                      : const Color(0xffCFD9E8), 
                    width: 1
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: photoController.selectedImagePath.value != ''
                    ? Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(photoController.selectedImagePath.value),
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 10,
                            right: 10,
                            child: GestureDetector(
                              onTap: () => photoController.clearImage(),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close, color: Colors.white, size: 20),
                              ),
                            ),
                          )
                        ],
                      )
                    : Center(
                        child: PhotoButton(
                          onPressed: () => _showImagePickerOptions(context),
                        ),
                      ),
              )),
              const SizedBox(height: 24),
              
              // Bouton Suivant
              Obx(() => builtButtonRemise(
                context, 
                'Suivant', 
                photoController.selectedImagePath.value != '' ? () {
                  qrController.generate();
                  Get.to(() => GenerateCodeView(
                    imagePath: photoController.selectedImagePath.value,
                    imageFile: photoController.selectedImageFile.value!,
                  ));
                } : null,
                isEnabled: photoController.selectedImagePath.value != '',
              )),
            ],
          ),
        ),
      ),
    );
  }
}