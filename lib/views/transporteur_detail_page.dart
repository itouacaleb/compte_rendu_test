// transporteur_detail_page.dart
import 'package:flutter/material.dart';
import 'package:mondialgp/controllers/transporteur_controller.dart';
import 'package:mondialgp/views/transporteur_detail.dart';
import 'package:provider/provider.dart';

class TransporteurDetailPage extends StatelessWidget {
  const TransporteurDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TransporteurController(context),
      child: const TransporteurDetailView(),
    );
  }
}
