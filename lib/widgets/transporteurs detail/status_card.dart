// widgets/status_card.dart
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/app_routes.dart';
import 'package:provider/provider.dart';
import '../../controllers/transporteur_controller.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TransporteurController>(context);
    final status = controller.getStatus();

    Color statusColor;
    switch (status) {
      case "En Transit":
        statusColor = const Color(0xffDA6129);
        break;
      case "Colis remis":
        statusColor = const Color(0xff2C9726);
        break;
      default: // "En préparation"
        statusColor = const Color(0xff2D62FF);
    }

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          // Ligne du statut
          GestureDetector(
            onTap: controller.showStatusDialog,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Statut", style: _titleStyle()),
                _buildStatusIndicator(status, statusColor),
              ],
            ),
          ),

          // Option "Procéder à la remise" (visible seulement si statut = "Colis remis")
          if (status == "Colis remis") ...[
            GestureDetector(
              onTap: () {
                // Navigation vers la page de remise
                Get.toNamed(AppRoutes.remiseColis);
              },
              child: Container(
                padding: const EdgeInsets.only(top: 20),
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Procéder à la remise",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: const Color(0xff2248B9),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Color(0xff2248B9),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusIndicator(String status, Color color) {
    return Container(
      height: 53,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: [
          const Icon(Icons.circle, color: Colors.white, size: 10),
          const SizedBox(width: 8),
          Text(status, style: _statusTextStyle()),
          const SizedBox(width: 8),
          const Icon(Icons.expand_more, color: Colors.white, size: 20),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xffCFD9E8), width: 1),
      borderRadius: BorderRadius.circular(12),
    );
  }

  TextStyle _titleStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: const Color(0xff00103F),
    );
  }

  TextStyle _statusTextStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: Colors.white,
    );
  }
}
