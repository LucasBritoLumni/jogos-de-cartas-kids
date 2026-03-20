import 'dart:convert';

import 'package:brinca_junto/context/hora-da-leitura/data/model/book_simple_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SimplesController extends GetxController {
  bool isLoading = true;
  List<PaginaModel> pages = [];
  String bookTitle = '';
  int currentPage = 0;
  int totalPages = 0;

  @override
  void onInit() {
    super.onInit();
    final String bookName = Get.arguments['book'];
    loadBook(bookName);
  }

  Future<void> loadBook(String bookName) async {
    try {
      isLoading = true;
      update();

      // Carrega o arquivo JSON do livro
      final String response =
          await rootBundle.loadString('assets/json/books/$bookName');
      final Map<String, dynamic> jsonData = jsonDecode(response);

      // Extrai os dados do livro
      final Map<String, dynamic> bookData = jsonData['data'][0];

      final List<dynamic> paginasData = bookData['paginas'];
      print(paginasData);
      // Converte o JSON para o modelo BookSimpleModel
      final book = BookSimpleModel.fromMap(bookData);

      // Atualiza os dados do controller
      bookTitle = book.nome;
      pages = book.paginas;
      totalPages = pages.length;

      // Garante que o índice inicial seja válido
      if (totalPages == 0) {
        pages = [
          PaginaModel(
            id: 0,
            imagem: '',
            audio: '',
            texto: 'Nenhuma página encontrada',
          )
        ];
        totalPages = 1;
      }

      currentPage = 0; // Sempre começa na primeira página

      isLoading = false;
      update();
    } catch (e) {
      print('Erro ao carregar o livro: $e');
      // Em caso de erro, cria uma página de erro
      pages = [
        PaginaModel(
          id: 0,
          imagem: '',
          audio: '',
          texto: 'Erro ao carregar o livro: $e',
        )
      ];
      totalPages = 1;
      currentPage = 0;
      isLoading = false;
      update();
    }
  }

  void nextPage() {
    if (currentPage < totalPages - 1) {
      currentPage++;
      update();
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      currentPage--;
      update();
    }
  }

  void goToPage(int page) {
    if (page >= 0 && page < totalPages) {
      currentPage = page;
      update();
    }
  }

  PaginaModel getCurrentPage() {
    if (pages.isEmpty || currentPage < 0 || currentPage >= pages.length) {
      return PaginaModel(
        id: 0,
        imagem: '',
        audio: '',
        texto: 'Página não encontrada',
      );
    }
    return pages[currentPage];
  }
}
