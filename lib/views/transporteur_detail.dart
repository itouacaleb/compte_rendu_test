// views/transporteur_detail_view.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mondialgp/widgets/transporteurs%20detail/stats_card.dart';
import 'package:provider/provider.dart';
import '../controllers/transporteur_controller.dart';
import '../widgets/transporteurs detail/sender_item.dart';
import '../widgets/transporteurs detail/status_card.dart';
import '../widgets/transporteurs detail/request_item.dart';

class TransporteurDetailView extends StatefulWidget {
  const TransporteurDetailView({super.key});

  @override
  State<TransporteurDetailView> createState() => _TransporteurDetailViewState();
}

class _TransporteurDetailViewState extends State<TransporteurDetailView> {
  int _selectedTabIndex = 0; // 0 pour Envoyeurs, 1 pour Demandes

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TransporteurController>(context);

    return Scaffold(
      appBar: _buildAppBar(controller),
      body: _buildBody(controller),
    );
  }

  AppBar _buildAppBar(TransporteurController controller) {
    return AppBar(
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        onPressed: () => controller.navigateBack(),
      ),
      title: Text(
        'Détails',
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w700,
          fontSize: 18,
          color: const Color(0xff00103F),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.more_horiz, color: Colors.black),
          onPressed: controller.showOptions,
        ),
      ],
      backgroundColor: Colors.white,
      elevation: 0,
    );
  }

  Widget _buildBody(TransporteurController controller) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFlightDetails(),
            const SizedBox(height: 14),
            StatsCard(stats: controller.getStats()),
            const SizedBox(height: 14),
            const StatusCard(),
            const SizedBox(height: 14),
            _buildTabsSection(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildFlightDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xffCFD9E8), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Détail du vol",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: const Color(0xff00103F),
            ),
          ),
          const Icon(Icons.expand_more),
        ],
      ),
    );
  }

  Widget _buildTabsSection(TransporteurController controller) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffCFD9E8), width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabsHeader(),
          const SizedBox(height: 20),
          _selectedTabIndex == 0
              ? _buildSendersList(controller)
              : _buildRequestsList(controller),
        ],
      ),
    );
  }

  Widget _buildTabsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildTabButton("Envoyeurs", 0),
        _buildTabButton("Demandes", 1),
      ],
    );
  }

  Widget _buildTabButton(String text, int index) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xff2248B9) : Colors.transparent,
              width: 2.0,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color:
                isSelected ? const Color(0xff2248B9) : const Color(0xff00103F),
          ),
        ),
      ),
    );
  }

  Widget _buildSendersList(TransporteurController controller) {
    return Column(
      children: [
        ...controller
            .getSenders()
            .map((sender) => SenderItem(sender: sender))
            .toList(),
      ],
    );
  }

  Widget _buildRequestsList(TransporteurController controller) {
    return Column(
      children: [
        ...controller
            .getRequests()
            .map((request) => RequestItem(request: request))
            .toList(),
      ],
    );
  }
}
