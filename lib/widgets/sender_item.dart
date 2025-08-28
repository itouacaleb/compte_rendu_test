// widgets/sender_item.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/data/models/sender_model.dart';


class SenderItem extends StatelessWidget {
  final Sender sender;

  const SenderItem({super.key, required this.sender});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSenderInfo(),
            _buildChatButton(),
          ],
        ),
        _buildPackageDetails(),
        const SizedBox(height: 35),
      ],
    );
  }

  Widget _buildSenderInfo() {
    return Row(
      children: [
        _buildAvatar(),
        const SizedBox(width: 12),
        Text(sender.name, style: _nameTextStyle()),
      ],
    );
  }

  Widget _buildAvatar() {
    if (sender.imagePath != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Image.asset(
          sender.imagePath!,
          width: 53,
          height: 53,
          fit: BoxFit.cover,
        ),
      );
    } else {
      return CircleAvatar(
        radius: 26,
        backgroundColor: const Color(0xffC26DFF),
        child: Text(
          sender.initials!,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
      );
    }
  }

  Widget _buildChatButton() {
    return Row(
      children: [
        const Icon(Icons.chat, color: Color(0xff2248B9), size: 20),
        const SizedBox(width: 4),
        Text('Chat', style: _chatTextStyle()),
      ],
    );
  }

  Widget _buildPackageDetails() {
    return Padding(
      padding: const EdgeInsets.only(left: 65),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("poids", style: _detailLabelStyle()),
              Text("contenant du colis", style: _detailLabelStyle()),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(sender.weight, style: _detailValueStyle()),
              Text(sender.packageContent, style: _detailValueStyle()),
            ],
          ),
        ],
      ),
    );
  }

  TextStyle _nameTextStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: const Color(0xff00103F),
    );
  }

  TextStyle _chatTextStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: const Color(0xff2248B9),
    );
  }

  TextStyle _detailLabelStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: const Color(0xff798096),
    );
  }

  TextStyle _detailValueStyle() {
    return GoogleFonts.poppins(
      fontWeight: FontWeight.w400,
      fontSize: 14,
      color: const Color(0xff798096),
    );
  }
}