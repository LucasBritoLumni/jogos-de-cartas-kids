
import 'package:brinca_junto/core/binding/binding.dart';
import 'package:brinca_junto/core/controller/theme_controller.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ThemeController());

  // // Inicializar AdMob
  // await AdConfig.initialize();

  // // Inicializar controladores
  // Get.put(NativePayController());
  // Get.put(AdController());

  runApp(
    GetMaterialApp(
      initialRoute: AppRoutes.splashPage,
      getPages: AppPages.pages,
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      themeMode: ThemeMode.system,
      locale: const Locale('pt', 'BR'),
      title: 'Jogos de cartas',
    ),
  );
}
