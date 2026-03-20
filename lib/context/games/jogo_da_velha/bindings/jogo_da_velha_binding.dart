import 'package:get/get.dart';
import '../partida/controller/jogo_da_velha_controller.dart';

class JogoDaVelhaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JogoDaVelhaController>(
      () => JogoDaVelhaController(),
    );
  }
} 