import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/widgets/bouton.dart';
import '../controllers/profile_controller.dart';
import '../app_routes.dart';

class WelcomeView extends GetView<ProfileController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo en haut de la page
              Image.asset(
                'assets/images/LOGO.png',
                height: 31.12,
                width: 128.52,
              ),
              const SizedBox(height: 160),
              buildTitle(),

              // Utilisation de Obx pour observer les changements d'état
              Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildCard(
                        image: 'assets/images/demandeur.png',
                        label: 'Demandeur',
                        isSelected:
                            controller.selectedProfile.value == 'demandeur',
                        onTap: () => controller.selectProfile('demandeur'),
                      ),
                      const SizedBox(width: 5),
                      _buildCard(
                        image: 'assets/images/porteur.png',
                        label: 'Transporteur',
                        isSelected:
                            controller.selectedProfile.value == 'transporteur',
                        onTap: () => controller.selectProfile('transporteur'),
                      ),
                    ],
                  )),
              const SizedBox(height: 30),
              builtButton(
                context,
                'Commencer',
                () {
                  if (controller.selectedProfile.value == 'demandeur') {
                    Get.toNamed(AppRoutes.detail);
                  } else if (controller.selectedProfile.value ==
                      'transporteur') {
                    Get.toNamed(AppRoutes.home);
                  } else {
                    Get.snackbar(
                      'Sélection requise',
                      'Veuillez choisir un profil avant de continuer',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.orange,
                      colorText: Colors.white,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required String image,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: Card(
          color: Colors.white,
          child: Container(
            width: 162,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color:
                    isSelected ? const Color(0xff2248B9) : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    image,
                    width: double.infinity,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(
                            label,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: const Color(0xff00103F),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 5),
                        width: 20,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: isSelected
                                  ? const Color(0xff2248B9)
                                  : Colors.grey,
                              width: 2),
                          color: isSelected
                              ? const Color(0xff2248B9)
                              : Colors.transparent,
                        ),
                        child: isSelected
                            ? const Icon(Icons.check,
                                size: 16, color: Colors.white)
                            : const SizedBox.shrink(),
                      ),
                    ],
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

Widget buildTitle() {
  return Text(
    'Choix du profil',
    textAlign: TextAlign.center,
    style: GoogleFonts.poppins(
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: const Color(0xff00103F),
    ),
  );
}
