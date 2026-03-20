import 'dart:convert';

import 'package:brinca_junto/context/hora-da-leitura/data/model/books_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeBooksController extends GetxController {
  ///LISTA DE TIPOS DE JOGOS
  List<BooksModel> listBooks = [];

  bool isLoading = true;
  bool userIsPremium = false;


  Future<List<BooksModel>> getBooks() async {
    final String response =
        await rootBundle.loadString('assets/json/list_books.json');

    final body = jsonDecode(response);

    List<BooksModel> getlistBooks = [];
    getlistBooks = (body['data'] as List).map((item) {
        return BooksModel.fromMap(item);
    }).toList();

    return getlistBooks;
  }

  ///FUNÇÃO PARA SETAR NA LISTA A LISTA QUE FOI PEGA NA API
  setListmodalities() async {
    isLoading = true;
    update();
    listBooks = await getBooks();
    print(listBooks);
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
  

  @override
  void onInit() async {
    await getPlanInMemorie();
    await setListmodalities();

    super.onInit();
  }
}
