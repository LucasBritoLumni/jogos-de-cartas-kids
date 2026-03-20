import 'package:brinca_junto/context/games/quem_sou_eu/partida/controller/quem_sou_eu_partida_controller.dart';
import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class QuemSouEuPartidaPage extends StatelessWidget {
  const QuemSouEuPartidaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<QuemSouEuPartidaController>(
      init: QuemSouEuPartidaController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppAppBar.appBarBack(
            title: 'Quem sou eu',
            onTap: () => Get.back(),
            actions: [
              IconButton(
                icon: const Icon(Icons.stop, color: Colors.white),
                onPressed: () => controller.encerrarPartidaManualmente(),
                tooltip: 'Encerrar Partida',
              ),
            ],
            bgColor: controller.getBackgroundColor(),
          ),
          backgroundColor: controller.getBackgroundColor(),
          body: SafeArea(
            child: Obx(() => controller.isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : _buildCurrentState(context, controller)),
          ),
        );
      },
    );
  }

  Widget _buildCurrentState(
      BuildContext context, QuemSouEuPartidaController controller) {
    return OrientationBuilder(
      builder: (context, orientation) {
        // Se o jogo terminou, mostra o ranking
        if (controller.partidaEncerrada) {
          return _buildTelaFinal(controller);
        }

        // Se está na etapa de preparação, mostra tela para colocar na testa
        if (controller.mostrandoPreparacao) {
          return _buildTelaPreparacao(controller);
        }

        // Se não, mostra a tela de jogo
        return _buildTelaJogo(controller, orientation);
      },
    );
  }

  Widget _buildTelaPreparacao(QuemSouEuPartidaController controller) {
    return GestureDetector(
      onTap: () => controller.confirmarPronto(),
      child: Container(
        color: AppThemes.primaryRegular,
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  FontAwesomeIcons.handsHolding,
                  color: Colors.white,
                  size: 60,
                ),
                const SizedBox(height: 40),
                AppText.title(
                  text: 'É a vez de ${controller.jogadorAtual.name}',
                  color: Colors.white,
                  fontSize: 28,
                ),
                const SizedBox(height: 24),
                AppText.description(
                  text:
                      'Vire o celular de lado, coloque o celular na testa e toque na tela para iniciar',
                  color: Colors.white,
                  fontSize: 18,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                AppText.description(
                  text:
                      'Os outros jogadores darão dicas para você adivinhar a palavra',
                  color: Colors.white,
                  fontSize: 16,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppText.description(
                    text: 'Toque na tela para começar',
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTelaJogo(
      QuemSouEuPartidaController controller, Orientation orientation) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: orientation == Orientation.portrait
          ? _buildTelaJogoPortrait(controller)
          : _buildTelaJogoLandscape(controller),
    );
  }

  Widget _buildTelaJogoPortrait(QuemSouEuPartidaController controller) {
    return Column(
      children: [
        // Informações do jogador e cronômetro
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Jogador: ${controller.jogadorAtual.name}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Obx(() => _buildCronometro(controller.tempoRestante.value)),
          ],
        ),
        const SizedBox(height: 16),

        // Palavra atual
        Expanded(
          child: Center(
            child: _buildPalavraAtual(controller),
          ),
        ),

        // Botões de ação
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildBotaoAcao(
              texto: 'Não Acertei',
              cor: Colors.orange,
              icone: FontAwesomeIcons.xmark,
              onPressed: () => controller.pularPalavra(),
            ),
            _buildBotaoAcao(
              texto: 'Acertei!',
              cor: Colors.green,
              icone: Icons.check,
              onPressed: () => controller.acertarPalavra(),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildTelaJogoLandscape(QuemSouEuPartidaController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Jogador: ${controller.jogadorAtual.name}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),

            // Pontos
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${controller.conteudoAtual?.pontos} ${controller.conteudoAtual?.pontos == 1 ? 'ponto' : 'pontos'}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Obx(() => _buildCronometro(controller.tempoRestante.value)),
          ],
        ),
        const SizedBox(height: 9),
        _buildPalavraAtual(controller),
        const SizedBox(height: 9),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBotaoAcao(
              texto: 'Não Acertei',
              cor: Colors.orange,
              icone: FontAwesomeIcons.xmark,
              onPressed: () => controller.pularPalavra(),
            ),
            const SizedBox(width: 16),
            _buildBotaoAcao(
              texto: 'Acertei!',
              cor: Colors.green,
              icone: Icons.check,
              onPressed: () => controller.acertarPalavra(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPalavraAtual(QuemSouEuPartidaController controller) {
    final conteudo = controller.conteudoAtual;
    if (conteudo == null) {
      return const Text('Sem conteúdo disponível');
    }

    return SingleChildScrollView(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Se tiver imagem, exibe
        if (conteudo.imagemUrl != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Image.network(
              conteudo.imagemUrl!,
              height: 120,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_not_supported, size: 80),
            ),
          ),

        // Texto principal
        Text(
          conteudo.texto,
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),

        // Pontos

        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Image.network(
            conteudo.imagemUrl ?? "",
            height: 120,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.image_not_supported, size: 80),
          ),
        ),
      ],
    ));
  }

  Widget _buildCronometro(int segundos) {
    // Formatar segundos para MM:SS
    final minutos = (segundos / 60).floor();
    final segs = segundos % 60;
    final formatado = '$minutos:${segs.toString().padLeft(2, '0')}';

    // Definir cor baseada no tempo restante
    Color cor = Colors.green;
    if (segundos < 10) {
      cor = Colors.red;
    } else if (segundos < 30) {
      cor = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        formatado,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildBotaoAcao({
    required String texto,
    required Color cor,
    required IconData icone,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icone, color: Colors.white),
      label: Text(
        texto,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: cor,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }

  Widget _buildTelaFinal(QuemSouEuPartidaController controller) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          AppText.title(
            text: '🏁 Pontuação Atual',
            fontSize: 28,
            color: AppThemes.primaryRegular,
          ),
          const SizedBox(height: 8),
          AppText.description(
            text: 'Ranking de Pontuação',
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 24),

          // Lista de ranking
          Expanded(
            child: _buildRanking(controller),
          ),

          // Botões de ação final
          const SizedBox(height: 16),
          AppButtons.buttonSizeWithIcon(
            title: 'Continuar o jogo',
            color: Colors.green,
            onTap: () => controller.iniciarNovaRodada(),
            icon: FontAwesomeIcons.play,
          ),
          // const SizedBox(height: 16),
          // SizedBox(
          //   width: double.infinity,
          //   child: AppButtons.buttonSizeWithIcon(
          //     title: 'Voltar',
          //     color: AppThemes.primaryRegular,
          //     onTap: () => Get.back(),
          //     icon: FontAwesomeIcons.arrowLeft,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildRanking(QuemSouEuPartidaController controller) {
    final jogadores = controller.jogadoresOrdenadosPorPontuacao;

    return ListView.builder(
      itemCount: jogadores.length,
      itemBuilder: (context, index) {
        final jogador = jogadores[index];
        final ehPrimeiro = index == 0;

        return Card(
          elevation: ehPrimeiro ? 5 : 2,
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          color: ehPrimeiro ? Colors.amber.shade100 : null,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: _getCoresPosicao(index),
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              jogador.name,
              style: TextStyle(
                fontWeight: ehPrimeiro ? FontWeight.bold : FontWeight.normal,
                fontSize: ehPrimeiro ? 18 : 16,
              ),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${jogador.score} pts',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Color _getCoresPosicao(int index) {
    switch (index) {
      case 0:
        return Colors.amber; // Ouro
      case 1:
        return Colors.grey.shade400; // Prata
      case 2:
        return Colors.brown.shade300; // Bronze
      default:
        return Colors.blue.shade300;
    }
  }
}
