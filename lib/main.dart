import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_routes.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Ici, tu peux initialiser des services globaux, par exemple :
  // await initDatabase();
  // await initSharedPreferences();

  runApp(const MondialGpApp());
}

class MondialGpApp extends StatelessWidget {
  const MondialGpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MondialGP',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: AppRoutes.welcome,
      getPages: AppRoutes.pages,
      // Optionnel : Gestion globale des erreurs dans GetX
      unknownRoute: GetPage(
        name: '/notfound',
        page: () => Scaffold(
          body: Center(
            child: Text(
              'Page non trouvée',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
      ),
      defaultTransition: Transition.fade, // transition fluide entre pages
    );
  }
}
