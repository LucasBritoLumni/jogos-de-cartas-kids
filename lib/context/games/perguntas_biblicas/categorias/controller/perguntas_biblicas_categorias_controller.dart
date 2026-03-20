import 'dart:convert';

import 'package:brinca_junto/context/games/perguntas_biblicas/data/model/categoria_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PerguntasBiblicasCategoriasController extends GetxController {
  ///LISTA DE CATEGORIAS DE PERGUNTAS BÍBLICAS
  List<CategoriasPerguntasBiblicasModel> listCategorias = [];

  ///LISTA DE CATEGORIAS SELECIONADAS
  List<int> listIdsSelecteds = [];

  bool isLoading = true;
  bool isLoadingButton = false;
  bool userIsPremium = false;

  Future<List<CategoriasPerguntasBiblicasModel>> getModelitis() async {
    final String response = await rootBundle.loadString(
        'assets/json/games/perguntas-biblicas/perguntas-biblicas-categories.json');

    final body = jsonDecode(response);

    List<CategoriasPerguntasBiblicasModel> getListCategorias = [];
    getListCategorias = (body['categorias'] as List).map((item) {
      return CategoriasPerguntasBiblicasModel.fromMap(item);
    }).toList();

    return getListCategorias;
  }

  ///FUNÇÃO PARA CARREGAR AS CATEGORIAS DO JSON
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