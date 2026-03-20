import 'package:get/get.dart';
import 'package:brinca_junto/core/controller/theme_controller.dart';
import 'package:brinca_junto/core/controller/main_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    // Get.put(MimicalizandoController(), permanent: true);
  }
}
