import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/jogo_da_velha_controller.dart';
import '../widgets/tabuleiro_widget.dart';
import '../widgets/ranking_widget.dart';

class JogoDaVelhaPage extends StatelessWidget {
  const JogoDaVelhaPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JogoDaVelhaController>(
      builder: (controller) => Scaffold(
        backgroundColor: controller.corFundo.value,
        appBar: AppAppBar.appBarWithBack(
          onTap: () => Get.back(),
          title: 'Jogo da Velha',
          bgColor: controller.corFundo.value,
        ),
        body: controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Center(child: _buildCurrentState(context, controller)),
      ),
    );
  }

  Widget _buildCurrentState(
      BuildContext context, JogoDaVelhaController controller) {
    if (controller.mostrarFeedbackVitoria.value) {
      return _buildFeedbackVitoria(controller);
    }

    if (controller.mostrarRanking.value) {
      return _rankingWidget(controller);
    }

    return const TabuleiroWidget();
  }

  Widget _buildFeedbackVitoria(JogoDaVelhaController controller) {
    final vencedor = controller.jogo.vencedor;
    final mensagem = vencedor != null
        ? '${vencedor.nome} venceu!'
        : 'Empate!\n Joguem novamente para decidir o vencedor!';

    return Container(
      color: Colors.green,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText.title(
              text: mensagem,
              color: Colors.white,
              textAlign: TextAlign.center,
              fontSize: 32,
            ),
            const SizedBox(height: 16),
            if (vencedor != null)
              AppText.title(
                text: '${vencedor.nome} ganhou ${vencedor.vitorias} vitórias!',
                color: Colors.white,
                textAlign: TextAlign.center,
                fontSize: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _rankingWidget(JogoDaVelhaController controller) {
    return const RankingWidget();
  }
}
