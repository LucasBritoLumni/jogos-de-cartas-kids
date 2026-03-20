import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBannerPayment {
  // static Widget main({String? expiracao}) {
  //   NativePayController controller = Get.find<NativePayController>();

  //   print(controller.hasGift);
  //   print(controller.userIsPremium);
  //   print(expiracao != null);
  //   if (controller.isLoading) {
  //     return AppLoading.loading();
  //   } else if (controller.hasGift && !controller.userIsPremium) {
  //     return gift(
  //         controller: controller); // Supondo que `gift()` retorne um `Widget`
  //   } else if (!controller.userIsPremium && !controller.hasGift) {
  //     return premium(); // Supondo que `premium()` retorne um `Widget`
  //   } else if (controller.userIsPremium && expiracao != null) {
  //     return userPremium(
  //         expiracao: expiracao); // `expiracao` já é garantido como não nulo
  //   } else {
  //     return Container(); // Retorna um container vazio por padrão
  //   }
  // }

  // static Widget gift({required NativePayController controller}) {
  //   print('controller.timeLeft - ${controller.timeLeft}');
  //   return InkWell(
  //     onTap: () {
  //       Get.toNamed(AppRoutes.nativePayMainPage);
  //     },
  //     child: Container(
  //       height: 85,
  //       decoration: BoxDecoration(
  //           border: Border.all(color: AppThemes.white, width: 2),
  //           borderRadius: BorderRadius.circular(9),
  //           gradient: const LinearGradient(colors: [
  //             AppThemes.primaryDark,
  //             AppThemes.primaryRegular,
  //             AppThemes.primaryRegular
  //           ])),
  //       child: Stack(
  //         children: [
  //           Row(
  //             children: [
  //               SizedBox(
  //                 height: 80,
  //                 child: Image.asset('assets/images/coins.png'),
  //               ),
  //               Expanded(
  //                   child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   AppText.description(
  //                       text: 'Destrave todos os jogos, com um', fontSize: 15),
  //                   AppText.title(text: 'SUPER DESCONTÃO', fontSize: 18),
  //                   const SizedBox(height: 15)
  //                 ],
  //               ))
  //             ],
  //           ),
  //           Align(
  //             alignment: Alignment.bottomRight,
  //             child: SizedBox(
  //               height: 23,
  //               child: SlideCountdown(
  //                 separatorStyle: const TextStyle(
  //                     fontSize: 12,
  //                     fontWeight: FontWeight.w600,
  //                     color: AppThemes.greyDarkest),
  //                 style: const TextStyle(
  //                   fontSize: 12,
  //                   fontWeight: FontWeight.bold,
  //                   color: AppThemes.dark,
  //                 ),
  //                 duration: controller.timeLeft,
  //                 separatorPadding: const EdgeInsets.symmetric(horizontal: 2),
  //                 padding: const EdgeInsets.all(3),
  //                 separatorType: SeparatorType.symbol,
  //                 decoration: const BoxDecoration(
  //                   color: AppThemes.white,
  //                   borderRadius: BorderRadius.only(
  //                     topLeft: Radius.circular(3),
  //                     bottomRight: Radius.circular(3),
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }

  static Widget premium() {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoutes.paymentSubscriptionPage);
      },
      child: Container(
        height: 90,
        decoration: BoxDecoration(
            border: Border.all(color: AppThemes.white, width: 2),
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
                colors: [AppThemes.primaryRegular, AppThemes.primaryRegular])),
        child: Stack(
          children: [
            Row(
              children: [
                SizedBox(
                  height: 90,
                  child: Image.asset('assets/images/dados.png'),
                ),
                Expanded(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText.description(
                        text: 'Seja premium e destrave    ', fontSize: 18),
                    AppText.title(text: 'TODOS OS JOGOS    ', fontSize: 18),
                  ],
                ))
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget userPremium({
    required String expiracao,
  }) {
    return Center(
        child: AppText.title(
            text: DateTime.parse(expiracao).month > 9
                ? 'Seu plano está ativo até: ${DateTime.parse(expiracao).day}/${DateTime.parse(expiracao).month}/${DateTime.parse(expiracao).year}'
                : 'Seu plano está ativo até: ${DateTime.parse(expiracao).day}/0${DateTime.parse(expiracao).month}/${DateTime.parse(expiracao).year}',
            fontSize: 18,
            textAlign: TextAlign.center));
  }
}
