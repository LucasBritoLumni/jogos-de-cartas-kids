import 'dart:convert';

import 'package:brinca_junto/context/games/quem_sou_eu/data/model/categoria_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:brinca_junto/core/model/user_model.dart';

class QuemSouEuCategoriasController extends GetxController {
  ///LISTA DE TIPOS DE JOGOS
  List<CategoriasQuemSouEuModel> listCategorias = [];

  UserModel? user;

  ///LISTA DE JOGOS SELECIONADOS
  List<int> listIdsSelecteds = [];
  // int listIdsSelecteds = 0;

  bool isLoading = true;
  bool isLoadingButton = false;
  bool hasGift = false;
  bool userIsPremium = false;

  Future<List<CategoriasQuemSouEuModel>> getModelitis() async {
    final String response = await rootBundle.loadString(
        'assets/json/games/quem-sou-eu/quem-sou-eu-categories.json');

    final body = jsonDecode(response);

    List<CategoriasQuemSouEuModel> getListCategorias = [];
    getListCategorias = (body['categorias'] as List).map((item) {
      return CategoriasQuemSouEuModel.fromMap(item);
    }).toList();

    return getListCategorias;
  }

  ///FUNÇÃO PARA SETAR NA LISTA A LISTA QUE FOI PEGA NA API
  setListmodalities() async {
    isLoading = true;
    update();
    listCategorias = await getModelitis();
    update();
    isLoading = false;
    update();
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

  void toggleCategoria(int id) {
    if (listIdsSelecteds.contains(id)) {
      listIdsSelecteds.remove(id);
    } else {
      listIdsSelecteds.add(id);
    }
    update();
  }

  bool isCategoriaSelected(int id) {
    return listIdsSelecteds.contains(id);
  }

  bool get hasCategoriasSelected => listIdsSelecteds.isNotEmpty;

  @override
  void onInit() async {
    await getPlanInMemorie();
    await setListmodalities();

    super.onInit();
  }
}
