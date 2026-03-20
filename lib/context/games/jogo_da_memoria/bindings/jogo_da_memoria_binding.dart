import 'package:get/get.dart';
import '../partida/controller/jogo_da_memoria_partida_controller.dart';
import '../categorias/controller/jogo_da_memoria_categorias_controller.dart';

class JogoDaMemoriaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JogoDaMemoriaPartidaController>(
      () => JogoDaMemoriaPartidaController(),
    );
    Get.lazyPut<JogoDaMemoriaCategoriasController>(
      () => JogoDaMemoriaCategoriasController(),
    );

  }
} 