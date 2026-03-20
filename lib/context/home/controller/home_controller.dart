import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/core/model/list_games_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:brinca_junto/core/model/user_model.dart';

class HomeController extends GetxController {
  ///LISTA DE TIPOS DE JOGOS
  List<ListGamesModel> listGames = [];

  UserModel? user;

  ///LISTA DE JOGOS SELECIONADOS
  List<int> listIdsSelecteds = [];
  // int listIdsSelecteds = 0;

  bool isLoading = true;
  bool isLoadingButton = false;
  bool hasGift = false;
  bool userIsPremium = false;


  Future<List<ListGamesModel>> getModelitis() async {
    final String response =
        await rootBundle.loadString('assets/json/list_home.json');

    final body = jsonDecode(response);

    List<ListGamesModel> getlistGames = [];
    getlistGames = (body['data'] as List).map((item) {
      return ListGamesModel.fromMap(item);
    }).toList();

    return getlistGames;
  }

  ///FUNÇÃO PARA SETAR NA LISTA A LISTA QUE FOI PEGA NA API
  setListmodalities() async {
    isLoading = true;
    update();
    listGames = await getModelitis();
    update();
    isLoading = false;
    update();
  }

 

  userHasGift() {
    if (!userIsPremium) {
      getViewInMemorie();
    }
  }

  Future<bool> getViewInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('viewPlan') != null) {
      bool u = prefs.getBool('viewPlan')!;
      hasGift = u;
      update();
      return u;
    } else {
      return false;
    }
  }

  Future<bool> getPlanInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getString('p-qwe') != null) {
      var u = prefs.getString('p-qwe');
      userIsPremium = u != "PREMIUM";
      update();
      return true;
    } else {
      return false;
    }
  }

  

  @override
  void onInit() async {
    await getPlanInMemorie();
    await userHasGift();
    await setListmodalities();

    super.onInit();
  }
}
