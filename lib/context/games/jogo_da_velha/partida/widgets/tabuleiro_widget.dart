import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/jogo_da_velha_model.dart';
import '../controller/jogo_da_velha_controller.dart';

class TabuleiroWidget extends StatelessWidget {
  const TabuleiroWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JogoDaVelhaController>();

    return GetBuilder<JogoDaVelhaController>(
      builder: (_) => Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildInfoJogadores(controller),
                const SizedBox(height: 20),
                _buildTabuleiro(controller, context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoJogadores(JogoDaVelhaController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildJogadorInfo(controller.jogador1, controller),
        _buildJogadorInfo(controller.jogador2, controller),
      ],
    );
  }

  Widget _buildJogadorInfo(Jogador jogador, JogoDaVelhaController controller) {
    final isJogadorAtual = controller.isJogadorAtual(jogador);

    return Container(
      padding: const EdgeInsets.all(8),
      constraints: const BoxConstraints(maxWidth: 100, minWidth: 100),
      decoration: BoxDecoration(
        color: isJogadorAtual
            ? Colors.blue.withOpacity(0.2)
            : Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border:
            isJogadorAtual ? Border.all(color: Colors.blue, width: 2) : null,
      ),
      child: Column(
        children: [
          AppText.title(
            text: jogador.nome,
            color: isJogadorAtual ? Colors.blue : Colors.black,
          ),
          AppText.title(
            text: jogador.simbolo == SimboloJogador.xis ? '❌' : '⭕',
            color: controller.getCorSimbolo(jogador.simbolo),
            fontSize: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildTabuleiro(JogoDaVelhaController controller, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: List.generate(3, (linha) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(3, (coluna) {
              return _buildCelula(controller, linha, coluna, context);
            }),
          );
        }),
      ),
    );
  }

  Widget _buildCelula(JogoDaVelhaController controller, int linha, int coluna, BuildContext context) {
    final simbolo = controller.jogo.tabuleiro[linha][coluna];
    final celulaOcupada = simbolo != SimboloJogador.vazio;
    final jogadorAtual = controller.jogadorAtual ?? controller.jogador1;
    final naoEhVezDoJogador = controller.jogadorAtual != null && controller.jogadorAtual != jogadorAtual;

    return GestureDetector(
      onTap: () {
        if (!controller.jogo.jogoTerminado && !celulaOcupada) {
          if (naoEhVezDoJogador) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Agora é a vez do ${controller.jogadorAtual?.nome}!'),
                duration: const Duration(seconds: 1),
              ),
            );
            return;
          }
          controller.fazerJogada(linha, coluna, jogadorAtual);
        } else if (celulaOcupada) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Esta célula já está ocupada!'),
              duration: Duration(seconds: 1),
            ),
          );
        }
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          color: celulaOcupada
              ? (simbolo == SimboloJogador.xis
                  ? AppThemes.primaryRegular.withOpacity(0.2)
                  : AppThemes.blueRegular.withOpacity(0.2))
              : Colors.white,
        ),
        child: Center(
          child: Text(
            simbolo == SimboloJogador.xis
                ? '❌'
                : simbolo == SimboloJogador.circulo
                    ? '⭕'
                    : '',
            style: TextStyle(
              fontSize: 40,
              color: controller.getCorSimbolo(simbolo),
            ),
          ),
        ),
      ),
    );
  }
}
