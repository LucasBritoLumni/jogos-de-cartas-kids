import 'package:brinca_junto/context/hora-da-leitura/data/model/books_model.dart';
import 'package:brinca_junto/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LivrosWidget {
  static Widget livrosWidget(BooksModel model) {
    return InkWell(
      onTap: () {
        Get.toNamed(AppRoutes.simplesLeitura, arguments: {
          'book': model.json,
        });
      },
      child: Container(
        
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(model.imagem),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
