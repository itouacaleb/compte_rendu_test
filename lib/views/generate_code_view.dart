import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:mondialgp/widgets/bouton.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:share_plus/share_plus.dart';
import '../controllers/qr_controller.dart';

class GenerateCodeView extends GetView<QrController> {
  const GenerateCodeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(QrController());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Code généré',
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
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: EdgeInsets.all(30),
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Code QR",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: const Color(0xff00103F),
                      )),
                  Icon(Icons.qr_code_2_rounded, size: 240, color: Colors.black),
                ],
              ),
            ),

            SizedBox(
              height: 15,
            ),
            //-----------------------------------------------------------------
            //
            Container(
                padding: EdgeInsets.all(30),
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
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Code PIN",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: const Color(0xff00103F),
                        )),
                    Container(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        height: 52,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xffECF1FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text("         "),
                            Text('X7QPW235',
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: const Color(0xff00103F),
                                )),
                            //paste icon button here

                            IconButton(
                              icon: const Icon(Icons.copy_sharp,
                                  color: Colors.black, size: 20),
                              onPressed: () {
                                // Action de copie
                              },
                            ),
                          ],
                        )),
                  ],
                )),
            SizedBox(
              height: 25,
            ),
            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: const Color(
                        0xff00103F), // couleur par défaut (bleu foncé)
                    height: 1.5,
                  ),
                  children: const [
                    TextSpan(text: " "), // espace au début comme ton texte
                    TextSpan(
                      text: "Partagez",
                      style: TextStyle(color: Colors.red), // rouge
                    ),
                    TextSpan(text: " ce code "), // normal
                    TextSpan(
                      text: "uniquement avec\n le destinataire",
                      style: TextStyle(color: Colors.red), // rouge
                    ),
                    TextSpan(
                      text:
                          " afin qu’il puisse\n récupérer son colis en toute sécurité.",
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 22),
            builtButton(
              context,
              'Partager le code',
              () async {
                final message = "Voici ton code de livraison : X7QPW235";
                Get.toNamed(AppRoutes.confirmation);
              },
              icon: Icons.share,
            ),
          ]),
        ),
      ),
    );
  }
}

//   await Share.share(message, subject: "Code de Livraison");}
