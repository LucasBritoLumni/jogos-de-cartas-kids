import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/context/players/controller/players_controller.dart';
import 'package:brinca_junto/context/players/model/player_model.dart';
import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/input_field/app_input_field.dart';
import 'package:brinca_junto/core/components/loading/loading.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';

class PlayersPage extends StatelessWidget {
  const PlayersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PlayersController>(
        init: PlayersController(),
        builder: (controller) {
          return Scaffold(
      
            appBar: AppAppBar.appBarBack(
                onTap: () {
                  Get.back();
                },
                title: "Jogadores"),
            body: controller.isLoading
                ? AppLoading.appLoadingScaffold(title: 'Carregando...')
                : Padding(
                    padding: const EdgeInsets.all(21.0),
                    child: ListView(
                      children: [
                        AppFormInputFieldWithIcon(
                            controller: controller.name,
                            iconPrefix: FontAwesomeIcons.user,
                            labelText: 'Nome do jogador',
                            validator: (_) => null,
                            onChanged: (e) {},
                            onSaved: (e) {}),
                        const SizedBox(
                          height: 9,
                        ),
                        AppButtons.buttonSize(
                            title: 'Add Jogador',
                            onTap: () {
                              controller.setPlayer();
                            }),
                        const SizedBox(
                          height: 21,
                        ),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.players.length,
                          itemBuilder: (context, index) {
                            PlayerModel player = controller.players[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 9),
                              child: Container(
                                height: 55,
                                decoration: BoxDecoration(
                                    color: AppThemes.bgSecundary,
                                    borderRadius: BorderRadius.circular(9)),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 20,
                                        width: 20,
                                        decoration: BoxDecoration(
                                            color: player.color,
                                            borderRadius:
                                                BorderRadius.circular(9)),
                                      ),
                                      const SizedBox(
                                        width: 9,
                                      ),
                                      AppText.title(
                                          text: player.name, fontSize: 18),
                                      const Spacer(),
                                      InkWell(
                                        onTap: () {
                                          controller.removePlayer(player);
                                        },
                                        child: const Icon(
                                          FontAwesomeIcons.trash,
                                          color: AppThemes.errorRegular,
                                          size: 18,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(
                          height: 43,
                        ),
                      ],
                    ),
                  ),
            floatingActionButton: SizedBox(
                width: 180,
                child: AppButtons.buttonWithDisable(
                    context: context,
                    title: 'Continuar',
                    onTap: () {
                      print(controller.route);
                      if (controller.players.isNotEmpty) {
                        controller.savePlayersToMemory();
                        print(controller.route);
                        Get.toNamed(controller.route, arguments: {
                          'players': controller.players,
                        });
                      }
                    },
                    enable: controller.players.isNotEmpty,
                    isLoading: false)),
          );
        });
  }
}
