import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/context/games/mimicalizando/partida/controller/mimicalizando_partida_controller.dart';
import 'package:brinca_junto/context/games/mimicalizando/partida/widgets/card_partida.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class MimicalizandoPartidaPage extends StatelessWidget {
  const MimicalizandoPartidaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MimicalizandoPartidaController>(
      init: MimicalizandoPartidaController(),
      builder: (controller) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Scaffold(
          appBar: AppAppBar.appBarBack(
            onTap: () => Get.back(),
            title: 'Mimicalizando',
            bgColor: controller.getBackgroundColor(),
          ),
          backgroundColor: controller.getBackgroundColor(),
          body: Center(child: _buildCurrentState(context, controller)),
        );
      },
    );
  }

  Widget _buildCurrentState(
      BuildContext context, MimicalizandoPartidaController controller) {
    if (!controller.gameStarted) {
      return CardPartida().inicial(
        onStart: () => controller.setGameStarted(),
      );
    }

    if (controller.isFinishedLoser) {
      return _buildGameOverlayLoser(context, controller);
    }

    if (controller.isFinishedWinner) {
      return _buildGameOverlayWinner(context, controller);
    }

    if (controller.isPlaying) {
      return _buildGameOverlayPlaying(context, controller);
    }

    if (controller.gameEnded) {
      return _buildRanking(controller);
    }

    return CardPartida().partida(
      palyer: controller.players[0].name,
      tema: controller.listConteudos[0].categoria,
      isRevealed: controller.isRevealed,
      titulo: controller.listConteudos[0].titulo,
      dica: controller.listConteudos[0].dica,
      pontos: controller.listConteudos[0].pontos,
      onReveal: () => controller.revealCard(),
      onStartGame: () => controller.startGame(),
    );
  }

  Widget _buildGameOverlayPlaying(
      BuildContext context, MimicalizandoPartidaController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppText.title(text: ' ${controller.currentTime}', fontSize: 100),
        const SizedBox(height: 40),
        SizedBox(
          width: 150,
          child: AppButtons.buttonSizeWithIcon(
            onTap: () => controller.onPlayerScored(context),
            title: 'Acertaram',
            color: Colors.green,
            icon: FontAwesomeIcons.check,
          ),
        ),
      ],
    );
  }

  Widget _buildGameOverlayLoser(
      BuildContext context, MimicalizandoPartidaController controller) {
    return _buildFeedbackOverlay(
      title: 'Ninguém acertou, então...',
      description:
          '${controller.players[0].name} perdeu ${controller.listConteudos[0].pontos} pontos',
      color: AppThemes.errorRegular,
    );
  }

  Widget _buildGameOverlayWinner(
      BuildContext context, MimicalizandoPartidaController controller) {
    return _buildFeedbackOverlay(
      title: '${controller.playerWhoGuessed?.name} acertou!',
      description:
          '${controller.players[0].name} e ${controller.playerWhoGuessed?.name} ganharam ${controller.listConteudos[0].pontos} pontos',
      color: Colors.green,
    );
  }

  Widget _buildFeedbackOverlay({
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      color: color,
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText.title(text: title, fontSize: 24, color: AppThemes.white),
          const SizedBox(height: 16),
          AppText.description(
              text: description, fontSize: 18, color: AppThemes.white),
        ],
      ),
    );
  }

  Widget _buildRanking(MimicalizandoPartidaController controller) {
    final sortedPlayers = [...controller.players];
    sortedPlayers.sort((a, b) => b.score.compareTo(a.score));

    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.title(text: '🏁 Fim de Jogo!', fontSize: 30),
              const SizedBox(height: 16),
              ...sortedPlayers.map((player) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: AppText.description(
                      text: '${player.name} — ${player.score} pontos',
                      fontSize: 21,
                    ),
                  )),
              const SizedBox(height: 32),
              AppButtons.buttonSizeWithIcon(
                title: 'Jogar Novamente',
                onTap: () => controller.restartGame(),
                icon: FontAwesomeIcons.play,
              )
            ],
          ),
        ),
      ),
    );
  }
}
