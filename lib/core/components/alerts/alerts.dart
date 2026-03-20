import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:url_launcher/url_launcher_string.dart';

class AppAlertsDialog {
  static alertOutWidget(
      {required BuildContext context,
      required Widget widget,
      bool? needClose = true,
      bool? barrieDismissible = false,
      double? maxHeight = 400,
      double? maxWidth = 250,
      Color? bgColor}) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: barrieDismissible!,
      barrierLabel: "",
      transitionDuration: const Duration(milliseconds: 200),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: animation,
            child: child,
          ),
        );
      },
      pageBuilder: (context, _, __) {
        return Align(
          child: Container(
            constraints:
                BoxConstraints(maxHeight: maxHeight!, maxWidth: maxWidth!),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(9)),
            child: Scaffold(
              backgroundColor: bgColor ?? Colors.transparent,
              body: Stack(
                children: [
                  Center(
                    child: widget,
                  ),
                  Visibility(
                    visible: needClose!,
                    child: IconButton(
                        onPressed: () {
                          Get.close(0);
                        },
                        icon: const Icon(
                          Icons.close,
                        )),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static alertMenssagemStatusWithBtn(
      {required String title,
      required String message,
      required String type,
      required BuildContext context,
      bool? barrieDismissible = true,
      String? route}) {
    return AppAlertsDialog.alertOutWidget(
        maxHeight: 300,
        maxWidth: 300,
        context: context,
        barrieDismissible: barrieDismissible,
        needClose: false,
        widget: Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9), color: AppThemes.white),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 300,
                  height: 80,
                  decoration: BoxDecoration(
                      color: type == "INFO"
                          ? AppThemes.primaryRegular
                          : type == "SUCCESS"
                              ? AppThemes.tealRegular
                              : type == "ERROR"
                                  ? AppThemes.errorRegular
                                  : AppThemes.orangeRegular,
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(9),
                          topRight: Radius.circular(9))),
                  child: Center(
                    child: Icon(
                      type == "INFO"
                          ? Icons.info
                          : type == "SUCCESS"
                              ? Icons.check
                              : type == "ERROR"
                                  ? Icons.close
                                  : Icons.warning,
                      color: AppThemes.white,
                      size: 33,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 21,
                ),
                AppText.title(
                    text: title, textAlign: TextAlign.center, fontSize: 16),
                const SizedBox(
                  height: 9,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 9, right: 9),
                  child: AppText.description(
                      text: message, textAlign: TextAlign.center),
                ),
                const Spacer(),
                SizedBox(
                  width: 150,
                  height: 40,
                  child: AppButtons.buttonSize(
                 
                      title: 'Entendido',
                      color: type == "INFO"
                          ? AppThemes.primaryRegular
                          : type == "SUCCESS"
                              ? AppThemes.tealRegular
                              : type == "ERROR"
                                  ? AppThemes.errorRegular
                                  : AppThemes.orangeRegular,
                      onTap: route != null
                          ? () {
                              Get.toNamed(route);
                            }
                          : () {
                              Get.close(0);
                            }),
                ),
                const SizedBox(
                  height: 9,
                ),
              ],
            ),
          ),
        ));
  }

  static alertVersionApp(
      {required String title,
      required String message,
      required String url,
      required BuildContext context,
      bool? barrieDismissible = true,
      String? route}) {
    return AppAlertsDialog.alertOutWidget(
        maxHeight: 300,
        maxWidth: 300,
        context: context,
        barrieDismissible: barrieDismissible,
        needClose: false,
        widget: Container(
          height: 300,
          width: 300,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9),
              color: AppThemes.bgPrimary),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 300,
                  height: 80,
                  decoration: const BoxDecoration(
                      color: AppThemes.primaryRegular,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(9),
                          topRight: Radius.circular(9))),
                  child: const Center(
                    child: Icon(
                      Icons.info,
                      color: AppThemes.white,
                      size: 33,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 21,
                ),
                AppText.title(
                    text: title, textAlign: TextAlign.center, fontSize: 16),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 9, right: 9),
                  child: AppText.description(
                      text: message, textAlign: TextAlign.center),
                ),
                const Spacer(),
                SizedBox(
                  width: 150,
                  height: 40,
                  child: AppButtons.buttonSize(
                 
                      title: 'Atualizar',
                      color: AppThemes.primaryRegular,
                      onTap: () {
                        launchUrlString(url);
                      }),
                ),
                const SizedBox(
                  height: 9,
                ),
              ],
            ),
          ),
        ));
  }
}
