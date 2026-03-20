import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/core/model/card_model.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/loading/loading.dart';
import 'package:brinca_junto/core/components/spacer/app_spacer.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/model/list_games_model.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:tcard/tcard.dart';

class AppCards {
  static Widget games({
    required ListGamesModel model,
    required Function() onTap,
    required bool userPremium,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 9),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9), color: AppThemes.bgCard),
          child: Opacity(
            opacity: 1,
            child: Stack(
              children: [
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, top: 12),
                            child: AppText.title(
                              text: model.nome,
                              fontSize: 18,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12),
                            child: AppText.description(
                              text: model.descricao,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, bottom: 12),
                            child: Row(
                              children: [
                                AppText.description(
                                  text: "Qtd Free: ",
                                ),
                                AppText.title(
                                  text: " ${model.qtdFree}",
                                ),
                                const SizedBox(
                                  width: 21,
                                ),
                                AppText.subTitle(
                                  text: "Qtd Vip:",
                                ),
                                AppText.title(
                                    text: " ${model.qtdVip}",
                                    color: AppThemes.primaryRegular),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: model.status != 'Disponível',
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      height: 24,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(6),
                              bottomLeft: Radius.circular(9)),
                          color: AppThemes.primaryRegular),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 8, right: 8, top: 2, bottom: 3),
                        child: AppText.subTitle(
                          text: model.status,
                        ),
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

  static Widget games2({
    required ListGamesModel model,
    required Function() onTap,
    required bool userPremium,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 9),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9), color: AppThemes.bgCard),
          child: Opacity(
            opacity: 1,
            child: Stack(
              children: [
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, top: 12),
                            child: AppText.title(
                              text: model.nome,
                              fontSize: 18,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12),
                            child: AppText.description(
                              text: model.descricao,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 12),
                        ],
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: model.status != 'Disponível',
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      height: 24,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(6),
                              bottomLeft: Radius.circular(9)),
                          color: AppThemes.primaryRegular),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 8, right: 8, top: 2, bottom: 3),
                        child: AppText.subTitle(
                          text: model.status,
                        ),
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

  static Widget gamesCategory({
    required ListGamesModel model,
    required Function() onTap,
    required bool selected,
    required bool userPremium,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 9),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                color: selected
                    ? AppThemes.primaryRegular
                    : model.status != 'Disponível'
                        ? AppThemes.bgSecundary
                        : AppThemes.bgSecundary,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(9),
              color: AppThemes.bgCard),
          child: Opacity(
            opacity: 1,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.bottomRight,
                  child: SizedBox(
                    height: 105,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        selected
                            ? Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                      color: AppThemes.primaryRegular,
                                      borderRadius: BorderRadius.circular(160)),
                                  child: const Center(
                                      child: Icon(
                                    Icons.check,
                                    size: 15,
                                    color: AppThemes.white,
                                  )),
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(160)),
                                ),
                              )
                      ],
                    ),
                  ),
                ),
                // Align(
                //   alignment: Alignment.topRight,
                //   child: Visibility(
                //     visible: model.premium == true && userPremium == false,
                //     child: Container(
                //       decoration: const BoxDecoration(
                //           color: Colors.amber,
                //           borderRadius: BorderRadius.only(
                //               topRight: Radius.circular(6),
                //               bottomLeft: Radius.circular(9))),
                //       child: Padding(
                //         padding: const EdgeInsets.only(
                //             left: 8, right: 8, top: 3, bottom: 3),
                //         child: AppText.title(
                //             text: 'vip', color: AppThemes.bgSecundary),
                //       ),
                //     ),
                //   ),
                // ),
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, top: 12),
                            child: AppText.title(
                              text: model.nome,
                              fontSize: 18,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12),
                            child: AppText.description(
                              text: model.descricao,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 6),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, bottom: 12),
                            child: Row(
                              children: [
                                AppText.description(
                                  text: "Cartas Free: ",
                                ),
                                AppText.title(
                                  text: " ${model.qtdFree}",
                                ),
                                const SizedBox(
                                  width: 21,
                                ),
                                AppText.subTitle(
                                  text: "Cartas Vip:",
                                ),
                                AppText.title(
                                    text: " ${model.qtdVip}",
                                    color: AppThemes.primaryRegular),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: model.status != 'Disponível',
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      height: 24,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(6),
                              bottomLeft: Radius.circular(9)),
                          color: AppThemes.primaryRegular),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 8, right: 8, top: 2, bottom: 3),
                        child: AppText.subTitle(
                          text: model.status,
                        ),
                      ),
                    ),
                  ),
                ),
                // Align(
                //     child: SizedBox(
                //   height: 51,
                //   width: 51,
                //   child: Image.network(
                //       model.categoriaIcone!.contains('/no-photo-jogos.jpg')
                //           ? ''
                //           : model.categoriaIcone!.replaceAll(
                //               'https://suite14.app.br/',
                //               'https://suite.app.br/api/')),
                // ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget cardsFirstBaralho(
      {required CardModel model,
      required PlayerModel player,
      required TCardController tCardController}) {
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.bgSecundary,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          width: 7,
          color: AppThemes.bgCard,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: player.color),
            borderRadius: BorderRadius.circular(9)),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 9,
                    ),
                    Center(
                        child: AppText.title(
                            text: player.name, color: player.color)),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: AppText.title(text: "${model.lvl}"),
                    ),
                    AppText.title(text: "🔥")
                  ],
                ),
              ),
              const SizedBox(
                height: 21,
              ),
              AppText.subTitle(text: model.baralho, fontSize: 21),
              const Spacer(),
              AppText.title(
                  textAlign: TextAlign.center, text: model.card, fontSize: 15),
              AppSpacer.spacerHeight(),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () {
                      tCardController.forward(direction: SwipDirection.Left);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                                color: AppThemes.white.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(99)),
                            child:
                                const Center(child: Icon(Icons.heart_broken)),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Container(
                                height: 25,
                                width: 25,
                                decoration: BoxDecoration(
                                    color: AppThemes.primaryRegular,
                                    borderRadius: BorderRadius.circular(99)),
                                child: Center(
                                    child:
                                        AppText.title(text: "-${model.lvl}")),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      tCardController.forward(direction: SwipDirection.Right);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                                color: AppThemes.white.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(99)),
                            child: const Center(child: Icon(Icons.favorite)),
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Container(
                                height: 25,
                                width: 25,
                                decoration: BoxDecoration(
                                    color: AppThemes.primaryRegular,
                                    borderRadius: BorderRadius.circular(99)),
                                child: Center(
                                    child:
                                        AppText.title(text: "+${model.lvl}")),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            ]),
      ),
    );
  }

  static Widget finish(
      {required Function() onTap,
      required List<PlayerModel> players,
      required TCardController tCardController,
      required BuildContext context}) {
    players.sort((a, b) => a.compareTo(b));
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.bgSecundary,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          width: 7,
          color: AppThemes.bgCard,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: players[0].color),
            borderRadius: BorderRadius.circular(9)),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 15,
              ),
              AppText.title(text: 'PLACAR'),
              const SizedBox(
                height: 33,
              ),
              Expanded(
                child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: players.length,
                    itemBuilder: (c, i) {
                      return Container(
                        decoration: BoxDecoration(
                            color: i == 0 ? AppThemes.primaryRegular : null),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              AppText.title(text: "${(i + 1)}º"),
                              const SizedBox(
                                width: 10,
                              ),
                              AppText.title(text: "${players[i].name}   "),
                              Visibility(
                                visible: i == 0,
                                child: const SizedBox(
                                  width: 3,
                                ),
                              ),
                              Visibility(
                                  visible: i == 0,
                                  child: const Icon(
                                    FontAwesomeIcons.trophy,
                                    size: 15,
                                    color: AppThemes.white,
                                  )),
                              const Spacer(),
                              AppText.title(text: players[i].score.toString()),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 100,
                      child: AppButtons.buttonSizeOutline(
                          context: context,
                          title: "Sair",
                          onTap: () {
                            Get.back();
                            Get.back();
                          }),
                    ),
                    AppButtons.buttonSize(title: "Jogar de novo", onTap: onTap),
                  ],
                ),
              ),
            ]),
      ),
    );
  }

  static Widget cardBaralhoLoading() {
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.bgSecundary,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          width: 7,
          color: AppThemes.bgCard,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: AppThemes.primaryRegular),
            borderRadius: BorderRadius.circular(9)),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppText.title(text: 'Próximo jogador'),
              AppLoading.loading()
            ]),
      ),
    );
  }
}
