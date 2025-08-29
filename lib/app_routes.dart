// app_routes.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mondialgp/views/doneView.dart';
import 'package:mondialgp/views/home.dart';
import 'package:mondialgp/views/remise_colis.dart';
import 'package:mondialgp/views/remise_produit_suite.dart';
import 'package:mondialgp/views/transporteur_detail_page.dart';
import 'package:mondialgp/views/welcome_view.dart';
import 'package:mondialgp/views/detail_view.dart';
import 'package:mondialgp/views/generate_code_view.dart';
import 'package:mondialgp/views/confirmation_view.dart';

class AppRoutes {
  static const welcome = '/';
  static const home = '/acceuil';
  static const detail = '/detail';
  static const generateCode = '/generate';
  static const handover = '/handover';
  static const confirmation = '/confirmation';
  static const transporteurDetail = '/transporteur_detail';
  static const remiseColis = '/remise_colis';
  static const remiseProduitSuite = '/remise_produit_suite';
  static const doneView = '/done';

  static final pages = [
    GetPage(name: welcome, page: () => const WelcomeView()),
    GetPage(name: home, page: () => const HomeView()),
    GetPage(name: detail, page: () => const DetailView()),

    // GenerateCodeView avec gestion des arguments optionnels
    GetPage(
      name: generateCode,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;

        // Récupérer les arguments s'ils existent
        final imagePath = args?['imagePath'] as String?;
        final imageFile = args?['imageFile'];

        return GenerateCodeView(
          imagePath: imagePath,
          imageFile: imageFile,
        );
      },
    ),

    // ConfirmationView avec gestion des arguments
    GetPage(
      name: confirmation,
      page: () {
        final args = Get.arguments as Map<String, dynamic>?;
        return ConfirmationView(
          imageFile: args?['imageFile'],
          pin: args?['pin'] ?? '',
        );
      },
    ),

    GetPage(
      name: transporteurDetail,
      page: () => const TransporteurDetailPage(),
    ),

    GetPage(name: remiseColis, page: () => RemiseColis()),
    GetPage(name: remiseProduitSuite, page: () => RemiseProduitSuite()),
    GetPage(name: doneView, page: () => DoneView()),
  ];
}
