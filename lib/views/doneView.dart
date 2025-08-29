import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/controllers/photo_controller.dart';
import 'package:mondialgp/controllers/qr_controller.dart';
import 'package:mondialgp/widgets/bouton.dart';

class DoneView extends StatelessWidget {
  final PhotoController photoController = Get.find<PhotoController>();
  final QrController qrController = Get.find<QrController>();

  DoneView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/colis.png",
                height: 160,
              ),
              const SizedBox(height: 35),
              Text(
                'Colis livré !',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: const Color(0xff00103F),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 25),
              Text(
                'Le colis de Clara Bernard a été marqué comme livré. L\'expéditeur a été notifié.',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: const Color(0xff00103F),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              builtButton(context, 'Retour à l\'accueil', () {
                photoController.clearImage();
                qrController.reset();
                Get.until((route) => Get.currentRoute == '/');
              }),
            ],
          ),
        ),
      ),
    );
  }
}
