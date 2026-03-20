import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/core/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainController extends GetxController {
  static MainController to = Get.find();

  ///Utilizada para saber se o usuário está logado
  bool isLoggedin = false;

  bool isDevBackMode = false;

  Rx<ThemeMode> currentTheme = ThemeMode.system.obs;

  UserModel? userModel;

  double lat = 0.0;
  double long = 0.0;

  ///FUNÇÃO PARA VERIFICAR SE O USUÁRIO ESTÁ LOGADO
  ///ESSA FUNÇÃO QUE DECIDE PARA QUAL PÁGINA O USUÁRIO DEVE IR
  verifyUserIsLoggedIn() async {
    await getUserInMemory();

    // Get.offAllNamed(AppRoutes.homePage);
  }

  ///FUNÇÃO PARA VERIFICAR SE EXISTE UM USUÁRIO SALVO NO ARMAZENAMENTO INTERNO
  ///CASO EXISTA UM USUÁRIO, ESSA FUNÇÃO VAI SETARR NO USERMODEL OS DADOS SALVOS
  Future<bool> getUserInMemory() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getString('user') != null) {
      var u = jsonDecode(prefs.getString('user')!);
      userModel = UserModel.fromMap(u);

      update();
      return true;
    } else {
      return false;
    }
  }

  ///Função utilizada para sair do aplicativo
  signout() async {
    await removeUserInMemorie();
    await verifyUserIsLoggedIn();
  }

  ///Função utilizada para remover o usuário da memória
  removeUserInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
  }

  Future<void> getAppVersion() async {
    // PackageInfo packageInfo = await PackageInfo.fromPlatform();

    // String version = packageInfo.version;

    // Map<String, dynamic>? bdVersion = await VersionApi().getVersion();
    // if (bdVersion != null) {
    //   if (bdVersion["version"] != "0.0.0") {
    //     if (bdVersion["version"] != version) {
    //       AppAlertsDialog.alertVersionApp(
    //         title: "Nova Atualização v${bdVersion["version"]}",
    //         barrieDismissible: false,
    //         message: bdVersion["message"],
    //         url: bdVersion["url"],
    //         context: Get.overlayContext!,
    //       );
    //     }
    //   }
    // }
  }

  void switchTheme() {
    currentTheme.value = currentTheme.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
  }

  @override
  void onReady() async {
    // await  signout();
    //  await removeUserInMemorie();

    await verifyUserIsLoggedIn();
    await getAppVersion();

    Future.delayed(const Duration(seconds: 5), () {
      switchTheme();
    });
    super.onReady();
  }

  setUserInMemorie({required UserModel user}) async {
    var prefs = await SharedPreferences.getInstance();
    // setPlanInMemorie(plan: userModel.plan.toString());
    await prefs.setString('user', jsonEncode(user.toMap()));
  }
}
