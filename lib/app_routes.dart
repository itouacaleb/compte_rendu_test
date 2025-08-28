// app_routes.dart
import 'package:get/get.dart';
import 'package:mondialgp/views/doneView.dart';
import 'package:mondialgp/views/remise_colis.dart';
import 'package:mondialgp/views/remise_produit_suite.dart'; // Ajoutez cet import
import 'package:mondialgp/views/transporteur_detail_page.dart';
import 'package:mondialgp/views/welcome_view.dart';
import 'package:mondialgp/views/home_view.dart';
import 'package:mondialgp/views/detail_view.dart';
import 'package:mondialgp/views/generate_code_view.dart';
import 'package:mondialgp/views/handover_view.dart';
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
  static const remiseProduitSuite = '/remise_produit_suite'; // Nouvelle route
  static const doneView = '/done';
  static final pages = [
    GetPage(name: welcome, page: () => const WelcomeView()),
    GetPage(name: home, page: () => HomeView()),
    GetPage(name: detail, page: () => const DetailView()),
    GetPage(name: generateCode, page: () => GenerateCodeView()),
    GetPage(name: handover, page: () => const HandoverView()),
    GetPage(name: confirmation, page: () => ConfirmationView()),
    GetPage(name: transporteurDetail, page: () => TransporteurDetailPage()),
    GetPage(name: remiseColis, page: () => RemiseColis()),
    GetPage(
        name: remiseProduitSuite,
        page: () => RemiseProduitSuite()), // Nouvelle page
    GetPage(
      name: doneView,
      page: () => DoneView(),
    )
  ];
}
