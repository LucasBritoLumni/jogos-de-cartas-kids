import 'package:brinca_junto/context/games/quem_sou_eu/categorias/controller/quem_sou_eu_categorias_controller.dart';
import 'package:brinca_junto/context/games/quem_sou_eu/partida/controller/quem_sou_eu_partida_controller.dart';
import 'package:get/get.dart';

class QuemSouEuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuemSouEuCategoriasController>(
      () => QuemSouEuCategoriasController(),
    );
    Get.lazyPut<QuemSouEuPartidaController>(
      () => QuemSouEuPartidaController(),
    );
  }
}
