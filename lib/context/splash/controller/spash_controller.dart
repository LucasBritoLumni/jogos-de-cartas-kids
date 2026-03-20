import 'package:brinca_junto/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    // Aguarda 2.5 segundos e navega para a Home
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAllNamed(AppRoutes.homePage); // ajuste sua rota aqui
    });
  }
}