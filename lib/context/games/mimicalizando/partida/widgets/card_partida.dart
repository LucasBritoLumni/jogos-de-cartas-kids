import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

class CardPartida {
  Widget inicial({
    required VoidCallback onStart,
  }) {
    return Center(
      child: Container(
        height: 500,
        width: 350,
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppThemes.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText.title(
                      text: 'Regras do jogo',
                      fontSize: 20,
                    ),
                    InkWell(
                      onTap: onStart,
                      child: AppText.description(
                        text: 'Clique para iniciar',
                        fontSize: 15,
                        color: AppThemes.primaryRegular,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppText.description(
                  text: ' 1º - A próxima carta vai mostrar o nome do jogador',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text:
                      ' 2º - O jogador deve ficar com o celular sem mostrar para ninguém',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text: ' 3º - O jogador deve falar o nome do tema para todos',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text:
                      ' 4º - O jogador deve clicar no botão para revelar a carta',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text:
                      ' 5º - O jogador vai ver a carta revelada e deve clicar no botão iniciar',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text:
                      ' 6º - O jogador vai ter 60 segundos para fazer a mimica',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text:
                      ' 7º - Se alguém acertar ganha 10 pontos e o jogador que fez a mimica ganha 10 pontos',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
                AppText.description(
                  text:
                      ' 8º - Se alguém ninguém acertar o jogador que está fazendo a mimica perde 10 pontos',
                  fontSize: 15,
                ),
                const SizedBox(height: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget partida({
    required String palyer,
    required String tema,
    required bool isRevealed,
    required String titulo,
    required String dica,
    required int pontos,
    required VoidCallback onReveal,
    required VoidCallback onStartGame,
  }) {
    final GlobalKey<FlipCardState> cardKey = GlobalKey<FlipCardState>();
    bool revel = false;

    return Center(
      child: FlipCard(
        key: cardKey,
        flipOnTouch: false,
        front: InkWell(
          onTap: () {
            cardKey.currentState?.toggleCard();
            revel = true;
          },
          child: Container(
            height: 450,
            width: 300,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppThemes.primaryRegular,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  AppText.title(
                    text: 'Jogador: $palyer',
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                  const SizedBox(height: 8),
                  AppText.title(
                    text: 'Tema: $tema',
                    fontSize: 18,
                  ),
                  const Spacer(),
                  Container(
                    width: 200,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppThemes.dark,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: AppText.title(
                        text: 'Revelar',
                        fontSize: 15,
                        color: AppThemes.primaryRegular,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        back: Container(
          height: 450,
          width: 300,
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppThemes.primaryRegular,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // AppText.description(
                //   text: 'Jogador: $palyer',
                //   fontSize: 21,
                // ),
                // const SizedBox(height: 8),
                // AppText.description(
                //   text: 'Tema: $tema',
                //   fontSize: 18,
                // ),
                const SizedBox(height: 8),
                AppText.description(
                  text: 'Dica: $dica',
                  fontSize: 18,
                ),
                const Spacer(),
                AppText.title(
                  text: titulo,
                  textAlign: TextAlign.center,
                  fontSize: 50,
                ),
                const Spacer(),
                InkWell(
                  onTap: onStartGame,
                  child: Container(
                    width: 200,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppThemes.dark,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: AppText.title(
                        text: 'Iniciar Mimica',
                        fontSize: 15,
                        color: AppThemes.primaryRegular,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
