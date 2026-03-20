import 'package:brinca_junto/context/games/quiz_do_milhao/categorias/controller/quiz_do_milhao_categorias_controller.dart';
import 'package:brinca_junto/context/games/quiz_do_milhao/partida/controller/quiz_do_milhao_partida_controller.dart';
import 'package:get/get.dart';

class QuizDoMilhaoBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuizDoMilhaoCategoriasController>(
        () => QuizDoMilhaoCategoriasController());
    Get.lazyPut<QuizDoMilhaoPartidaController>(
        () => QuizDoMilhaoPartidaController());
  }
} 