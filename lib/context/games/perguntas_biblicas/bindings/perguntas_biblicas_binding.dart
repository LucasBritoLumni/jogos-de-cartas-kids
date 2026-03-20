import 'package:brinca_junto/context/games/perguntas_biblicas/categorias/controller/perguntas_biblicas_categorias_controller.dart';
import 'package:brinca_junto/context/games/perguntas_biblicas/partida/controller/perguntas_biblicas_partida_controller.dart';
import 'package:get/get.dart';

class PerguntasBiblicasBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PerguntasBiblicasCategoriasController>(
        () => PerguntasBiblicasCategoriasController());
    Get.lazyPut<PerguntasBiblicasPartidaController>(
        () => PerguntasBiblicasPartidaController());
  }
} 