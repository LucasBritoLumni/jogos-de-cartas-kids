import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/banners/banners.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/cards/app_cards.dart';
import 'package:brinca_junto/core/components/loading/loading.dart';
import 'package:brinca_junto/core/components/spacer/app_spacer.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/model/list_games_model.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/routes/app_pages.dart';

import '../controller/games_home_controller.dart';

class GamesHomePage extends StatelessWidget {
  const GamesHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GamesHomeController>(
        init: GamesHomeController(),
        builder: (controller) {
          return Scaffold(
            appBar: AppAppBar.appBarBack(
              title: 'Jogos',
              onTap: () {
                Get.back();
              },
            ),
            backgroundColor: AppThemes.bgPrimary,
            body: controller.isLoading
                ? AppLoading.appLoadingScaffold(title: 'Carregando...')
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ListView(
                      children: [
                        AppText.description(
                          text:
                              'Ensine os valores cristãos para os seus filhos e divirta-se em família, volte no passado e ensine para as crianças jogos que unem a família.',
                        ),
                        AppSpacer.spacerHeight(height: 15),
                        AppBannerPayment.premium(),
                        Center(
                          child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.listGames.length,
                              itemBuilder: (c, i) {
                                ListGamesModel model = controller.listGames[i];
                                return AppCards.games(
                                    model: model,
                                    // selected: false,
                                    // selected: controller.listIdsSelecteds
                                    //     .contains(model.id),
                                    onTap: () async {
                                      // print(model.route);
                                      Get.toNamed(AppRoutes.playersPage,
                                          arguments: {
                                            'route': model.route!,
                                          });
                                    },
                                    userPremium: controller.userIsPremium);
                              }),
                        ),
                        AppSpacer.spacerHeight(height: 21),
                      ],
                    ),
                  ),
          );
        });
  }
}
