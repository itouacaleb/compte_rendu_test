// widgets/request_item.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/data/models/request.dart';

class RequestItem extends StatelessWidget {
  final Request request;

  const RequestItem({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(request.name, style: _nameTextStyle()),
            _buildAcceptButton(),
          ],
        ),
        _buildPackageDetails(),
        const SizedBox(height: 35),
      ],
    );
  }

  Widget _buildAcceptButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xff2D62FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Accepter',
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildPackageDetails() {
    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Poids", style: _detailLabelStyle()),
            Text("Contenu", style: _detailLabelStyle()),
            Text("Destination", style: _detailLabelStyle()),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(request.weight, style: _detailValueStyle()),
            Text(request.packageContent, style: _detailValueStyle()),
            Text(request.destination, style: _detailValueStyle()),
          ],
        ),
      ],
    );
  }

  TextStyle _nameTextStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: const Color(0xff00103F),
    );
  }

  TextStyle _detailLabelStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w500,
      fontSize: 12,
      color: const Color(0xff798096),
    );
  }

  TextStyle _detailValueStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w400,
      fontSize: 12,
      color: const Color(0xff798096),
    );
  }
}
