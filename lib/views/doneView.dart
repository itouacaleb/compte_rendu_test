import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/widgets/bouton.dart';

class DoneView extends StatelessWidget {
  final TextEditingController codeController = TextEditingController();

  DoneView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 35,
                  ),
                  Image.asset(
                    "assets/images/colis.png",
                    width: 2027,
                    height: 146,
                  ),

                  SizedBox(
                    height: 35,
                  ),

                  // Instruction
                  Center(
                    child: Text(
                      'Colis livré !',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        color: const Color(0xff00103F),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Center(
                    child: Text(
                      'Le colis de Clara Bernard a été\n marqué comme livré. L’expéditeur a\n été notifié.',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: const Color(0xff00103F),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: 50,
                  ),
                  // Bouton Suivant
                  Padding(
                    padding: const EdgeInsets.only(left: 50, right: 50),
                    child: builtButton(
                      context,
                      'Confirmer maitenant',
                      () {
                        if (codeController.text.isEmpty) {
                          Get.snackbar(
                            'Attention',
                            'Veuillez scanner ou entrer le code',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        } else {
                          // Logique pour traiter le code et passer à l'écran suivant
                          Get.snackbar(
                            'Succès',
                            'Code validé avec succès',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                          // Get.to(() => ProchainEcran()); // À remplacer par votre écran suivant
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
