import 'package:brinca_junto/core/components/banners/banners.dart';
import 'package:brinca_junto/core/components/logo/app_logo.dart';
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

import '../controller/home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        init: HomeController(),
        builder: (controller) {
          return Scaffold(
            // appBar: AppAppBar.appBarWithAccount(onTap: () {
            //   // Get.
            // }),
            backgroundColor: AppThemes.bgPrimary,
            body: controller.isLoading
                ? AppLoading.appLoadingScaffold(title: 'Carregando...')
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ListView(
                      children: [
                        const SizedBox(height: 21),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              child: AppLogo.logo(
                                width: 110,
                                height: 100,
                              ),
                            ),
                          ],
                        ),
                     
                        AppText.description(
                          text:
                              'Mais do que diversão: um convite à união, aos princípios e ao amor em família.',
                          fontSize: 16,
                        ),
                        AppSpacer.spacerHeight(height: 15),
                        Center(
                          child: ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: controller.listGames.length,
                              itemBuilder: (c, i) {
                                ListGamesModel model = controller.listGames[i];
                                return AppCards.games2(
                                    model: model,
                                    // selected: false,
                                    // selected: controller.listIdsSelecteds
                                    //     .contains(model.id),
                                    onTap: () async {
                                      Get.toNamed(model.route!);
                                    },
                                    userPremium: controller.userIsPremium);
                              }),
                        ),
                        AppSpacer.spacerHeight(height: 9),
                        AppBannerPayment.premium(),
                        AppSpacer.spacerHeight(height: 21),
                      ],
                    ),
                  ),
          );
        });
  }
}
