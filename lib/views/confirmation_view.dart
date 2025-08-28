import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:mondialgp/widgets/bouton.dart';

class ConfirmationView extends StatelessWidget {
  final TextEditingController codeController = TextEditingController();

  ConfirmationView({Key? key}) : super(key: key);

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
          'Confirmation',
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
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 35,
                ),
                Container(
                  height: 239.87,
                  width: 185.84,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                        12), // optionnel, pour arrondir les coins
                    image: const DecorationImage(
                      image: AssetImage(
                          "assets/images/demandeur.png"), // chemin vers ton image
                      fit: BoxFit
                          .cover, // ajuste l’image pour remplir le container
                    ),
                  ),
                ),
                SizedBox(
                  height: 35,
                ),

                // Instruction
                Center(
                  child: Text(
                    'Voulez-vous confirmer la \nremise du colis de Clara Bernard',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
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
                    'Contenant du colis:\nVêtement, cosmétiques, électronique',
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
                      Get.toNamed(AppRoutes.doneView);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
