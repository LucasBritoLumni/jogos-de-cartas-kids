import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/context/hora-da-leitura/data/model/book_simple_model.dart';
import 'package:brinca_junto/context/hora-da-leitura/simples/controller/simples_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:page_flip/page_flip.dart';

class SimplesPage extends StatelessWidget {
  const SimplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppBar.appBarBack(
        onTap: () => Get.back(),
        title: 'Leitura',
      ),
      body: GetBuilder<SimplesController>(
        init: SimplesController(),
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              Expanded(
                child: controller.totalPages > 0
                    ? PageFlipWidget(
                        key: ValueKey(controller.currentPage),
                        initialIndex: controller.currentPage,
                        backgroundColor: AppThemes.paperOffWhite,
                        onPageFlipped: (index) {
                          controller.goToPage(index);
                        },
                        children: List.generate(
                          controller.totalPages,
                          (index) => _buildPage(controller.pages[index]),
                        ),
                      )
                    : const Center(
                        child: Text('Nenhuma página disponível'),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: controller.currentPage > 0
                          ? controller.previousPage
                          : null,
                      child: const Text('Anterior'),
                    ),
                    Text(
                      '${controller.currentPage + 1} / ${controller.totalPages}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    TextButton(
                      onPressed:
                          controller.currentPage < controller.totalPages - 1
                              ? controller.nextPage
                              : null,
                      child: const Text('Próxima'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPage(PaginaModel page) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (page.imagem.isNotEmpty)
            Expanded(
              child: Image.asset(
                page.imagem,
                fit: BoxFit.contain,
              ),
            ),
          const SizedBox(height: 16),
          AppText.description(
            text: page.texto,
            color: AppThemes.textBlackLight,
            textAlign: TextAlign.start,
            fontSize: 21
          ),
        ],
      ),
    );
  }
}
