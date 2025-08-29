import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:mondialgp/widgets/bouton.dart';

class DetailView extends StatefulWidget {
  const DetailView({Key? key}) : super(key: key);

  @override
  _DetailViewState createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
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
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              padding: EdgeInsets.all(30),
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
                          Icon(Icons.circle,
                              size: 9, color: const Color(0xffDA6129)),
                          Text("En transit",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xffDA6129),
                              ))
                        ],
                      )
                    ],
                  ),
                  SizedBox(height: 15),
                  //Générez le code QR et le code PIN
                  GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.generateCode),
                    child: Row(
                      spacing: 5,
                      children: [
                        Expanded(
                          child: Text(
                            "Générez le code QR et le code PIN",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: const Color(0xff2248B9),
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(
                                  0xff2248B9), // même couleur que le texte
                            ),
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios,
                            size: 16, color: const Color(0xff2248B9))
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Détail du vol",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: const Color(0xff00103F),
                      )),
                  SizedBox(height: 30),
                  Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start, // alignement vertical du Row
                    children: [
                      // Icône de l'avion
                      Padding(
                        padding: const EdgeInsets.only(
                            top:
                                4), // ajuste la position verticale si nécessaire
                        child: Image.asset(
                          'assets/images/ariplanFly.png',
                          width: 30,
                        ),
                      ),

                      SizedBox(width: 10), // espace entre l'icône et le texte

                      // Texte et informations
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
                          SizedBox(height: 5),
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
                              SizedBox(width: 8),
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
                          SizedBox(height: 2),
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
                      color: const Color(0xffCFD9E8), // bordure ble
                      thickness: 1,
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment
                        .start, // aligne les enfants verticalement en haut
                    children: [
                      // Icône de l'avion
                      Padding(
                        padding: const EdgeInsets.only(
                            top:
                                4), // ajuste la position verticale pour aligner avec "Arrivé"
                        child: Image.asset(
                          'assets/images/ariplanCrach.png',
                          width: 30,
                        ),
                      ),

                      SizedBox(width: 10), // espace entre l'icône et le texte

                      // Texte et informations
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
                          SizedBox(height: 5),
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
                              SizedBox(width: 8),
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
                          SizedBox(height: 2),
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
            SizedBox(
              height: 20,
            ),

            //-----------------------------------------------------------------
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Détail du vol",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: const Color(0xff00103F),
                        )),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 10,
                          children: [
                            // Icône de l'avion
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.asset(
                                'assets/images/Frame.png',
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
                                            Icon(Icons.star,
                                                size: 12,
                                                color: const Color(0xffFFB800)),
                                            Text('5 (12 avis)',
                                                style: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  color:
                                                      const Color(0xff798096),
                                                )),
                                          ],
                                        ),
                                        Container(
                                          padding: EdgeInsets.symmetric(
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
                                //bouton message
                              ],
                            )
                          ],
                        ),
                        Container(
                            padding: EdgeInsets.only(
                                top: 12, bottom: 12, left: 20, right: 20),
                            decoration: BoxDecoration(
                              color: const Color(0xff2248B9),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Text("Message",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255),
                                )))
                      ],
                    )
                  ],
                )),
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
            SizedBox(
              height: 15,
            ),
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
                    Text("Photos du colis",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: const Color(0xff00103F),
                        )),
                    SizedBox(height: 0.7),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 10,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: Image.asset('assets/images/Frame2.png'),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                )),
            SizedBox(
              height: 22,
            ),
            builtButton(
              context,
              'Suivre le colis',
              () {},
            ),
          ]),
        ),
      ),
    );
  }
}
