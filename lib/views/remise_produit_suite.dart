// views/remise_produit_suite.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/widgets/bouton.dart';

class RemiseProduitSuite extends StatelessWidget {
  final TextEditingController codeController = TextEditingController();

  RemiseProduitSuite({Key? key}) : super(key: key);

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
              // Instruction
              Center(
                child: Text(
                  'Pour confirmer remettre le colis\n de Clara Bernard, veuillez scanner\n le code QR ou entrez le code',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: const Color(0xff00103F),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 130),

              // Bouton Scanner le code QR
              Center(
                child: Container(
                  width: 253,
                  height: 58,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFF2248B9),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: TextButton(
                    onPressed: () {
                      // Ajouter la logique de scan QR ici
                      Get.snackbar(
                          'Info', 'Fonctionnalité de scan à implémenter');
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.qr_code_scanner,
                              color: Color(0xFF2248B9)),
                          const SizedBox(width: 10),
                          Text(
                            "Scanner le code QR",
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF2248B9),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Séparateur "OU"
              Padding(
                padding: const EdgeInsets.only(left: 60, right: 60),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey[400],
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "OU",
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Divider(
                        color: Color.fromARGB(255, 188, 188, 188),
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.only(left: 60, right: 60),
                child: Container(
                  child: TextField(
                    textAlign: TextAlign.center,
                    controller: codeController,
                    decoration: InputDecoration(
                      hintText: "Entrez le code ici",
                      hintStyle: GoogleFonts.poppins(
                          fontSize: 14,
                          color: const Color.fromARGB(255, 188, 188, 188)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color.fromARGB(255, 214, 214, 214)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFF2248B9)),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 270,
              ),
              // Bouton Suivant
              builtButton(
                context,
                'Suivant',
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
            ],
          ),
        ),
      ),
    );
  }
}
