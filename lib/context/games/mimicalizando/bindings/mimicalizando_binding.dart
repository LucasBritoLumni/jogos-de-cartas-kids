import 'package:brinca_junto/context/games/mimicalizando/categorias/controller/mimicalizando_categorias_controller.dart';
import 'package:get/get.dart';

class MimicalizandoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MimicalizandoCategoriasController>(
        () => MimicalizandoCategoriasController());
  }
}
