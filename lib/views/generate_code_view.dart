import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/widgets/bouton.dart';
import 'package:share_plus/share_plus.dart';
import '../controllers/qr_controller.dart';
import 'confirmation_view.dart';

class GenerateCodeView extends StatelessWidget {
  final String? imagePath;
  final File? imageFile;
  final QrController controller = Get.find<QrController>();

  GenerateCodeView({super.key, this.imagePath, this.imageFile});

  void _showShareDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Partager le code',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: const Color(0xff00103F))),
                const SizedBox(height: 20),
                Image.asset('assets/images/codeQr.png',
                    width: 200, height: 200),
                const SizedBox(height: 15),
                Obx(() => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                          color: const Color(0xffECF1FA),
                          borderRadius: BorderRadius.circular(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(controller.pin.value,
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                  color: const Color(0xff2248B9))),
                          IconButton(
                            icon: const Icon(Icons.copy,
                                color: Color(0xff2248B9)),
                            onPressed: () {
                              Clipboard.setData(
                                  ClipboardData(text: controller.pin.value));
                              Get.snackbar('Succès', 'Code PIN copié !',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor:
                                      Colors.green.withOpacity(0.8),
                                  colorText: Colors.white);
                            },
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 20),
                builtButton(context, 'Partager maintenant', () async {
                  final message =
                      'Voici votre code de livraison MondialGP: ${controller.pin.value}';
                  await Share.share(message,
                      subject: 'Code de Livraison MondialGP');
                  Get.back();

                  // Navigation différente selon le contexte (transporteur ou demandeur)
                  if (imageFile != null) {
                    // Flux transporteur - aller vers ConfirmationView
                    Get.to(() => ConfirmationView(
                        imageFile: imageFile!, pin: controller.pin.value));
                  } else {
                    // Flux demandeur - juste un message de succès
                    Get.snackbar(
                      'Succès',
                      'Code partagé avec succès !',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.green.withOpacity(0.8),
                      colorText: Colors.white,
                    );
                  }
                }),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => Get.back(),
                  child: Text('Fermer',
                      style: GoogleFonts.poppins(
                          color: Colors.grey, fontWeight: FontWeight.w500)),
                ),
              ],
            ),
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
            onPressed: () => Get.back()),
        title: Text('Code généré',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: const Color(0xff00103F))),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Affichage conditionnel de la photo (flux transporteur)
              if (imageFile != null && imagePath != null) ...[
                Text('Photo du colis',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: const Color(0xff00103F))),
                const SizedBox(height: 12),
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      imageFile!,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ] else ...[
                // Section pour le colis sans photo (flux demandeur)
                Container(
                  padding: const EdgeInsets.all(30),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xffF8F9FD),
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: const Color(0xffCFD9E8), width: 1),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.qr_code_2,
                        size: 80,
                        color: const Color(0xff2248B9),
                      ),
                      const SizedBox(height: 16),
                      Text('Code QR généré pour le colis',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: const Color(0xff00103F))),
                      const SizedBox(height: 8),
                      Text('Colis N° 45095348',
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: const Color(0xff798096))),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              Text('Un code a été généré pour cette livraison',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: const Color(0xff00103F))),
              const SizedBox(height: 8),
              Obx(() => Text('Code: ${controller.pin.value}',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: const Color(0xff2248B9)))),
              const SizedBox(height: 24),

              // Information additionnelle
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffF8F9FD),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.info_outline,
                            color: Color(0xff2248B9), size: 20),
                        const SizedBox(width: 8),
                        Text('Instructions',
                            style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: const Color(0xff00103F))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      imageFile != null
                          ? 'Partagez ce code avec le destinataire pour qu\'il puisse récupérer son colis.'
                          : 'Partagez ce code avec le transporteur pour qu\'il puisse confirmer la réception de votre colis.',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: const Color(0xff798096)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              builtButton(
                  context, 'Partager le code', () => _showShareDialog(context)),
            ],
          ),
        ),
      ),
    );
  }
}
