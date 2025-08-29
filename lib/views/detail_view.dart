import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:mondialgp/widgets/bouton.dart';
import 'package:mondialgp/controllers/photo_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class DetailView extends StatefulWidget {
  const DetailView({Key? key}) : super(key: key);

  @override
  _DetailViewState createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  final PhotoController photoController = Get.find<PhotoController>();

  void _showImagePickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading:
                    const Icon(Icons.photo_library, color: Color(0xff2248B9)),
                title: const Text('Galerie'),
                onTap: () {
                  photoController.getImage(ImageSource.gallery);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.photo_camera, color: Color(0xff2248B9)),
                title: const Text('Appareil photo'),
                onTap: () {
                  photoController.getImage(ImageSource.camera);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleGenerateCode() async {
    // Vérifier si une photo est déjà sélectionnée
    if (photoController.selectedImagePath.value.isNotEmpty) {
      // Si une photo existe déjà, naviguer directement vers GenerateCodeView
      Get.toNamed(
        AppRoutes.generateCode,
        arguments: {
          'imagePath': photoController.selectedImagePath.value,
          'imageFile': photoController.selectedImageFile.value,
        },
      );
    } else {
      // Sinon, demander de prendre une photo d'abord
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            'Photo requise',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: const Color(0xff00103F),
            ),
          ),
          content: Text(
            'Vous devez d\'abord prendre une photo du colis avant de générer le code QR.',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: const Color(0xff798096),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Annuler',
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showImagePickerOptions(context);
              },
              child: Text(
                'Prendre une photo',
                style: GoogleFonts.poppins(
                  color: const Color(0xff2248B9),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Détails',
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
                padding: const EdgeInsets.all(30),
                width: double.infinity,
                height: 140,
                decoration: BoxDecoration(
                  color: const Color(0xffEDF2F9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Colis N° 45095348",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: const Color(0xff00103F),
                            )),
                        Row(
                          spacing: 5,
                          children: [
                            const Icon(Icons.circle,
                                size: 9, color: Color(0xffDA6129)),
                            Text("En transit",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                  color: const Color(0xffDA6129),
                                ))
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 15),
                    // Section pour prendre une photo et générer le code QR
                    Obx(() => photoController.selectedImagePath.value.isEmpty
                        ? GestureDetector(
                            onTap: () => _showImagePickerOptions(context),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "Prenez d'abord une photo du colis",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      color: const Color(0xff2248B9),
                                      decoration: TextDecoration.underline,
                                      decorationColor: const Color(0xff2248B9),
                                    ),
                                  ),
                                ),
                                const Icon(Icons.camera_alt,
                                    size: 16, color: Color(0xff2248B9))
                              ],
                            ),
                          )
                        : GestureDetector(
                            onTap: _handleGenerateCode,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "Générez le code QR et le code PIN",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      color: const Color(0xff2248B9),
                                      decoration: TextDecoration.underline,
                                      decorationColor: const Color(0xff2248B9),
                                    ),
                                  ),
                                ),
                                const Icon(Icons.arrow_forward_ios,
                                    size: 16, color: Color(0xff2248B9))
                              ],
                            ),
                          )),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Afficher la photo prise (si elle existe)
              Obx(() => photoController.selectedImagePath.value.isNotEmpty
                  ? Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            color: const Color(0xffCFD9E8), width: 1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Photo du colis prise",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: const Color(0xff00103F),
                              )),
                          const SizedBox(height: 16),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              File(photoController.selectedImagePath.value),
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              TextButton.icon(
                                onPressed: () =>
                                    _showImagePickerOptions(context),
                                icon: const Icon(Icons.edit,
                                    color: Color(0xff2248B9)),
                                label: Text(
                                  'Changer la photo',
                                  style: GoogleFonts.poppins(
                                    color: const Color(0xff2248B9),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () => photoController.clearImage(),
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                label: Text(
                                  'Supprimer',
                                  style: GoogleFonts.poppins(
                                    color: Colors.red,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink()),

              Container(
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Détail du vol",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: const Color(0xff00103F),
                        )),
                    const SizedBox(height: 30),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Image.asset(
                            'assets/images/ariplanFly.png',
                            width: 30,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Départ",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: const Color(0xff00103F),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Image.asset(
                                    'assets/images/dakar.png',
                                    width: 24,
                                    height: 16,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Dakar, Sénégal",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: const Color(0xff00103F),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Aéroport International Blaise Diagne',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: const Color(0xff798096),
                              ),
                            ),
                            Text(
                              "Mer. 18 Août 2025, 10:30 AM",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: const Color(0xff798096),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 15, bottom: 15),
                      child: Divider(
                        color: const Color(0xffCFD9E8),
                        thickness: 1,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Image.asset(
                            'assets/images/ariplanCrach.png',
                            width: 30,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Arrivé",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: const Color(0xff00103F),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Image.asset(
                                    'assets/images/france.png',
                                    width: 24,
                                    height: 16,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "France, Paris",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: const Color(0xff00103F),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Aéroport Paris-Charles-de-Gaulle (CDG)',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: const Color(0xff798096),
                              ),
                            ),
                            Text(
                              "Jeu. 19 Août 2025, 17:15",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: const Color(0xff798096),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              //-----------------------------------------------------------------
              Container(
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Détail du transporteur",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: const Color(0xff00103F),
                          )),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 10,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.asset(
                                  'assets/images/Frame.png',
                                  width: 53,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Column(
                                spacing: 5,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Camille Dubois",
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16,
                                        color: const Color(0xff00103F),
                                      )),
                                  Row(
                                    spacing: 4,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.star,
                                              size: 12,
                                              color: Color(0xffFFB800)),
                                          Text('5 (12 avis)',
                                              style: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 12,
                                                color: const Color(0xff798096),
                                              )),
                                        ],
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: const Color(0xffF0F0F0),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Text('Certifié',
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                              color: const Color.fromARGB(
                                                  255, 142, 142, 142),
                                            )),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                          Container(
                              padding: const EdgeInsets.only(
                                  top: 12, bottom: 12, left: 20, right: 20),
                              decoration: BoxDecoration(
                                color: const Color(0xff2248B9),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Text("Message",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: const Color.fromARGB(
                                        255, 255, 255, 255),
                                  )))
                        ],
                      )
                    ],
                  )),
              const SizedBox(height: 15),

              Container(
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
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Contenant du colis",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: const Color(0xff00103F),
                          )),
                      Text('Vêtements, cosmétiques',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: const Color(0xff798096),
                          )),
                    ],
                  )),
              const SizedBox(height: 15),

              Container(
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
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Photos du colis",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: const Color(0xff00103F),
                          )),
                      const SizedBox(height: 0.7),
                      // Afficher la photo prise ou les photos par défaut
                      Obx(() => photoController
                              .selectedImagePath.value.isNotEmpty
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                File(photoController.selectedImagePath.value),
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            )
                          : SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                spacing: 10,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: FittedBox(
                                      fit: BoxFit.contain,
                                      child: Image.asset(
                                          'assets/images/Frame2.png'),
                                    ),
                                  ),
                                ],
                              ),
                            ))
                    ],
                  )),
              const SizedBox(height: 22),
              builtButton(
                context,
                'Suivre le colis',
                () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
