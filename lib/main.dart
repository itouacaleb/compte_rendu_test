import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mondialgp/bindings/global_binding.dart';
import 'app_routes.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MondialGpApp());
}

class MondialGpApp extends StatelessWidget {
  const MondialGpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MondialGP',
      debugShowCheckedModeBanner: false,
      initialBinding: GlobalBinding(),
      theme: buildAppTheme(),
      initialRoute: AppRoutes.welcome,
      getPages: AppRoutes.pages, // <- Les bindings se gèrent ici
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
      defaultTransition: Transition.fade,
    );
  }
}
