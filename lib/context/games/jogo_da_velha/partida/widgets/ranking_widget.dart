import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/jogo_da_velha_controller.dart';

class RankingWidget extends StatelessWidget {
  const RankingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<JogoDaVelhaController>();

    return GetBuilder<JogoDaVelhaController>(
      builder: (_) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '🏆 Ranking',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...controller.rankingJogadores.asMap().entries.map((entry) {
              final index = entry.key;
              final jogador = entry.value;
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: index == 0
                      ? Colors.amber.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${index + 1}º',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          jogador.nome,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    Text(
                      '${jogador.vitorias} vitórias',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                AppButtons.buttonSize(
                    title: 'Jogar Novamente',
                    onTap: controller.reiniciarJogo,
                    color: AppThemes.successRegular),
                AppButtons.buttonSize(
                  title: 'Zerar Ranking',
                  onTap: controller.zerarPontuacao,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
