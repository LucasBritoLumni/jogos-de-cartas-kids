import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/jogo_da_memoria_partida_controller.dart';
import '../widgets/card_widget.dart';

class JogoDaMemoriaPartidaPage extends StatelessWidget {
  const JogoDaMemoriaPartidaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JogoDaMemoriaPartidaController>(
      builder: (controller) => Scaffold(
        appBar: AppAppBar.appBarBack(
          title: 'Jogo da Memória',
          onTap: () => Get.back(),
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                controller.finalizarPartida();
              },
            )
          ],
        ),
        body: controller.isLoading.value
            ? _buildLoading()
            : controller.players.isEmpty
                ? _buildSemJogadores()
                : controller.jogoFinalizado
                    ? _buildRanking(controller)
                    : controller.baralho.isEmpty
                        ? _buildLoading()
                        : Column(
                            children: [
                              const SizedBox(height: 10),
                              _buildJogadorAtual(controller),
                              const SizedBox(height: 10),
                              Expanded(child: _buildGrid(context, controller)),
                            ],
                          ),
      ),
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildSemJogadores() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.people_alt_outlined,
            size: 80,
            color: Colors.grey,
          ),
          const SizedBox(height: 16),
          const Text(
            'Não há jogadores cadastrados',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Adicione jogadores antes de iniciar o jogo',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Get.toNamed('/players',
                  arguments: {'route': '/jogo-da-memoria/level'});
            },
            icon: const Icon(Icons.add),
            label: const Text('Adicionar Jogadores'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppThemes.primaryRegular,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJogadorAtual(JogoDaMemoriaPartidaController controller) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: controller.jogadorAtual.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: controller.jogadorAtual.color.withOpacity(0.3),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Vez de',
                    style: TextStyle(
                      fontSize: 14,
                      color: controller.jogadorAtual.color.withOpacity(0.7),
                    ),
                  ),
                  Text(
                    controller.jogadorAtual.name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: controller.jogadorAtual.color,
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: controller.jogadorAtual.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Pontos: ${controller.jogadorAtual.score}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: controller.jogadorAtual.color,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _buildTimerWidget(controller),
      ],
    );
  }

  Widget _buildTimerWidget(JogoDaMemoriaPartidaController controller) {
    return Obx(() {
      final tempo = controller.tempoRestante.value;

      // Calcula a porcentagem de tempo restante para a barra de progresso
      // Usa um valor fixo apenas para o cálculo da porcentagem
      int tempoMaximo;
      switch (controller.level) {
        case 'easy':
          tempoMaximo = 30;
          break;
        case 'medium':
          tempoMaximo = 20;
          break;
        case 'hard':
          tempoMaximo = 15;
          break;
        default:
          tempoMaximo = 20;
      }

      final double porcentagem = tempo / tempoMaximo;

      // Define a cor baseada no tempo restante
      Color cor = Colors.green;
      bool tempoAcabando = false;

      if (tempo <= 5) {
        cor = Colors.red;
        tempoAcabando = true;
      } else if (tempo <= 10) {
        cor = Colors.orange;
      }

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tempo restante:',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      transform: tempoAcabando
                          ? (Matrix4.identity()
                            ..scale(1.0 + (0.2 * (tempo % 2))))
                          : Matrix4.identity(),
                      child: Icon(
                        Icons.timer,
                        color: cor,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 4),
                    AnimatedDefaultTextStyle(
                      style: TextStyle(
                        fontSize: tempoAcabando ? 18 : 16,
                        fontWeight: FontWeight.bold,
                        color: cor,
                      ),
                      duration: const Duration(milliseconds: 300),
                      child: Text('$tempo s'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: porcentagem,
                backgroundColor: Colors.grey.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(cor),
                minHeight: 8,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildGrid(
      BuildContext context, JogoDaMemoriaPartidaController controller) {
    final crossAxisCount = controller.level == 'easy'
        ? 2
        : controller.level == 'medium'
            ? 3
            : 4;

    if (controller.baralho.isEmpty) {
      return const Center(
        child: Text(
          'Sem cartas para exibir',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    try {
      return Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: controller.baralho.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemBuilder: (_, index) {
            if (index >= controller.baralho.length) {
              return const SizedBox.shrink();
            }

            final carta = controller.baralho[index];
            return CardWidget(
              card: carta,
              index: index,
            );
          },
        ),
      );
    } catch (e) {
      print('Erro ao renderizar grid: $e');
      return Center(
        child: Text(
          'Erro ao mostrar cartas: $e',
          style: const TextStyle(fontSize: 16, color: Colors.red),
        ),
      );
    }
  }

  Widget _buildRanking(JogoDaMemoriaPartidaController controller) {
    final ranking = controller.calcularRanking();

    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Jogo Finalizado! 🎉',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Parabéns a todos os jogadores!',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: ranking.length,
              itemBuilder: (context, index) {
                final player = ranking[index];
                final bool isPodium = index < 3; // Primeiros 3 lugares

                return AnimatedOpacity(
                  duration: Duration(milliseconds: 500 + (index * 100)),
                  opacity: 1.0,
                  child: AnimatedPadding(
                    duration: const Duration(milliseconds: 500),
                    padding: EdgeInsets.only(
                        bottom: 9,
                        left: isPodium ? 0 : 8,
                        right: isPodium ? 0 : 8),
                    child: Card(
                      elevation: isPodium ? 8 : 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: player.color.withOpacity(0.3),
                          width: isPodium ? 2 : 1,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        leading: _buildMedalha(index),
                        title: Text(
                          player.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: isPodium ? 18 : 16,
                            color: player.color,
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: player.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${player.score} ${player.score == 1 ? "ponto" : "pontos"}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: player.color,
                              fontSize: isPodium ? 18 : 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              AppButtons.buttonSize(
                  title: 'Jogar Novamente',
                  onTap: () {
                    controller.iniciarPartida();
                  }),
              AppButtons.buttonSize(
                  title: 'Menu Principal',
                  color: AppThemes.successRegular,
                  onTap: () {
                    Get.back();
                  }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMedalha(int position) {
    switch (position) {
      case 0: // Primeiro lugar
        return const CircleAvatar(
          backgroundColor: Color(0xFFFFD700), // Ouro
          radius: 18,
          child: Text('1º',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white)),
        );
      case 1: // Segundo lugar
        return const CircleAvatar(
          backgroundColor: Color(0xFFC0C0C0), // Prata
          radius: 18,
          child: Text('2º',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white)),
        );
      case 2: // Terceiro lugar
        return const CircleAvatar(
          backgroundColor: Color(0xFFCD7F32), // Bronze
          radius: 18,
          child: Text('3º',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white)),
        );
      default:
        return CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          radius: 18,
          child: Text('${position + 1}º',
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black54)),
        );
    }
  }
}
