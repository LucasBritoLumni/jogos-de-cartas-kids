import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/context/hora-da-leitura/home/controller/livros_home_controller.dart';
import 'package:brinca_junto/context/hora-da-leitura/home/widget/livros_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:brinca_junto/core/components/loading/loading.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';

class HomePageBooks extends StatelessWidget {
  const HomePageBooks({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeBooksController>(
        init: HomeBooksController(),
        builder: (controller) {
          return Scaffold(
            appBar: AppAppBar.appBarBack(onTap: () {
              Get.back();
            }),
            backgroundColor: AppThemes.bgPrimary,
            body: controller.isLoading
                ? AppLoading.appLoadingScaffold(title: 'Carregando...')
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ListView(
                      children: [
                        const SizedBox(height: 21),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: controller.listBooks.length,
                          itemBuilder: (context, index) {
                            return LivrosWidget.livrosWidget(
                                controller.listBooks[index]);
                          },
                        ),
                      ],
                    ),
                  ),
          );
        });
  }
}
