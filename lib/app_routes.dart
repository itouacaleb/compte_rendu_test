import 'package:get/get.dart';
import 'package:mondialgp/views/transporteur_detail_page.dart'; // Mise à jour de l'import
import 'views/welcome_view.dart';
import 'views/home_view.dart';
import 'views/detail_view.dart';
import 'views/generate_code_view.dart';
import 'views/handover_view.dart';
import 'views/confirmation_view.dart';

class AppRoutes {
  static const welcome = '/';
  static const home = '/acceuil';
  static const detail = '/detail';
  static const generateCode = '/generate';
  static const handover = '/handover';
  static const confirmation = '/confirmation';
  static const transporteurDetail = '/transporteur_detail';

  static final pages = [
    GetPage(name: welcome, page: () => const WelcomeView()),
    GetPage(name: home, page: () => HomeView()),
    GetPage(name: detail, page: () => const DetailView()),
    GetPage(name: generateCode, page: () => GenerateCodeView()),
    GetPage(name: handover, page: () => const HandoverView()),
    GetPage(name: confirmation, page: () => const ConfirmationView()),
    GetPage(
        name: transporteurDetail,
        page: () => TransporteurDetailPage()), // Mise à jour ici
  ];
}
