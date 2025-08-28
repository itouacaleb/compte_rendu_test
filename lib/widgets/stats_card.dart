// widgets/stats_card.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/data/models/sender_model.dart';

class StatsCard extends StatelessWidget {
  final TransportStats stats;

  const StatsCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Statistiques", style: _titleStyle()),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem('${stats.totalWeight}', 'Kg au total'),
              _buildStatItem('${stats.totalEarnings.toInt()}', '€ gagné'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: value,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 45,
              color: const Color(0xff2248B9),
            ),
          ),
          TextSpan(
            text: label,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xffCFD9E8), width: 1),
    );
  }

  TextStyle _titleStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: const Color(0xff00103F),
    );
  }
}
