import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:mondialgp/controllers/home_controller.dart';
import 'package:mondialgp/widgets/bouton.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with SingleTickerProviderStateMixin {
  late HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController(this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _controller,
      child: SafeArea(
        child: Scaffold(
          bottomNavigationBar: Consumer<HomeController>(
            builder: (context, controller, child) {
              return BottomNavigationBar(
                currentIndex: controller.currentIndex,
                onTap: controller.updateCurrentIndex,
                type: BottomNavigationBarType.fixed,
                selectedItemColor: const Color(0xff2248B9),
                unselectedItemColor: Colors.grey,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Accueil',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.message),
                    label: 'Message',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.notifications),
                    label: 'Notification',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: 'Profil',
                  ),
                ],
              );
            },
          ),
          body: Padding(
            padding: const EdgeInsets.all(22),
            child: Consumer<HomeController>(
              builder: (context, controller, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Bonjour \nChristian",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w800,
                            fontSize: 24,
                            color: const Color(0xff00103F),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xff2248B9),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.add, color: Colors.white),
                              const SizedBox(width: 8),
                              Text(
                                "Creer une\n annonce",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Cartes horizontales
                    SizedBox(
                      height: 180,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildCard("2", "Colis en cours de\nvoyage"),
                          const SizedBox(width: 16),
                          _buildCard("5", "Colis en cours de\nvoyage"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),

                    // TabBar
                    TabBar(
                      controller: controller.tabController,
                      isScrollable: true,
                      indicatorColor: const Color(0xff2248B9),
                      labelColor: const Color(0xff00103F),
                      unselectedLabelColor: Colors.grey.shade400,
                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),
                      tabs:
                          controller.tabs.map((tab) => Tab(text: tab)).toList(),
                    ),
                    const SizedBox(height: 20),

                    // TabBarView
                    Expanded(
                      child: TabBarView(
                        controller: controller.tabController,
                        children: controller.tabs.map((tab) {
                          return SingleChildScrollView(
                            child: Column(
                              children: [
                                _buildTabContent(),
                                const SizedBox(height: 20),
                                _buildTabContent3(),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String value, String title) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      height: 122,
      decoration: BoxDecoration(
        color: const Color(0xffCFD9F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // Partie texte
          Expanded(
            flex: 3,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xff00103F), // bleu foncé visible
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    value,
                    style: const TextStyle(
                      color: Color(0xff00103F),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Partie image + cercle
          Expanded(
            flex: 2,
            child: Stack(
              clipBehavior:
                  Clip.none, // permet de dépasser légèrement si nécessaire
              children: [
                Positioned(
                  bottom: -80,
                  right: 0,
                  child: Container(
                    width: 150, // réduire taille pour ne pas cacher le texte
                    height: 150,
                    decoration: const BoxDecoration(
                      color: Color(0xff00103F),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  right: -30,
                  child: Image.asset(
                    'assets/images/valise.png',
                    width: 180, // réduire largeur pour ne pas cacher le texte
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return Container(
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
          Text(
            "Détail du vol",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: const Color(0xff00103F),
            ),
          ),
          const SizedBox(height: 20),

          // Section Départ/Arrivée
          _buildFlightInfo(),
          const SizedBox(height: 20),

          // Barre de progression
          _buildProgressBar(),
          const SizedBox(height: 20),

          // Statistiques
          _buildStats(),
          const SizedBox(height: 20),
          builtButton(
            context,
            'Plus de détails',
            () {
              Get.toNamed(AppRoutes.transporteurDetail);
            },
          ),
          builtButton2(
            context,
            'Expire dans : 0jr 23h',
            icon: Icons.access_time,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent3() {
    return Container(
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
          Text(
            "Détail du vol",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: const Color(0xff00103F),
            ),
          ),
          const SizedBox(height: 20),

          // Section Départ/Arrivée
          _buildFlightInfo(),
          const SizedBox(height: 20),

          // Barre de progression
          _buildProgressBar(),
          const SizedBox(height: 20),

          // Statistiques
          _buildStats(),
          const SizedBox(height: 20),
          builtButton(
            context,
            'Plus de détails',
            () {
              Get.toNamed(AppRoutes.transporteurDetail);
            },
          ),
          builtButton3(
            context,
            'Expire dans : 8jrs 23h',
            icon: Icons.access_time,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildFlightInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLocationInfo(
            'assets/images/dakar.png', "Dakar, Sen", '22 Nov, 2024'),
        _buildAirplaneIcon(),
        _buildLocationInfo(
            'assets/images/france.png', "Paris, France", '23 Nov, 2024'),
      ],
    );
  }

  Widget _buildLocationInfo(String image, String city, String date) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Image.asset(
            image,
            width: 32,
            height: 24,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          city,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: const Color(0xff2248B9),
          ),
        ),
        Text(
          date,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: const Color(0xff798096),
          ),
        ),
      ],
    );
  }

  Widget _buildAirplaneIcon() {
    return Transform.rotate(
      angle: pi / 2,
      child: const Icon(
        Icons.airplanemode_active,
        color: Color(0xff2248B9),
        size: 32,
      ),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F7FC),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _BuildMetric("10", "Kg reçus", Color(0xFF2C9726)),
              _BuildMetric("14", "Kg disponible", Color(0xFFE07C44)),
            ],
          ),
          const SizedBox(height: 15),
          Stack(
            children: [
              Container(
                height: 10,
                decoration: BoxDecoration(
                  color: const Color(0xFFE07C44),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              FractionallySizedBox(
                widthFactor: 10 / 24,
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2C9726),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Tarif: 5€ par Kg',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return const Row(
      children: [
        Expanded(
          child: StatContainer(
            title: 'Envoyeurs',
            value: '3',
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: StatContainer(
            title: 'Demande',
            value: '1',
          ),
        ),
      ],
    );
  }
}

class _BuildMetric extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _BuildMetric(this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

class StatContainer extends StatelessWidget {
  final String title;
  final String value;

  const StatContainer({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 89,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F7FC),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2B355B),
              fontWeight: FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFF2B355B),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
