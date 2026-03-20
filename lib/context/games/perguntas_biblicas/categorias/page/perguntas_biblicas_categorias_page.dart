import 'package:brinca_junto/context/games/perguntas_biblicas/categorias/controller/perguntas_biblicas_categorias_controller.dart';
import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PerguntasBiblicasCategoriasPage extends StatelessWidget {
  const PerguntasBiblicasCategoriasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PerguntasBiblicasCategoriasController>(
        init: PerguntasBiblicasCategoriasController(),
        builder: (controller) {
          return Scaffold(
            appBar: AppAppBar.appBarBack(
                onTap: () {
                  Get.back();
                },
                title: 'Categorias'),
            body: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: AppText.description(
                            text:
                                'Selecione as categorias de perguntas bíblicas que você deseja responder:'),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: controller.listCategorias.length,
                          itemBuilder: (context, index) {
                            final categoria = controller.listCategorias[index];
                            return InkWell(
                              onTap: () =>
                                  controller.toggleCategoria(categoria.id),
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: controller
                                            .isCategoriaSelected(categoria.id)
                                        ? AppThemes.primaryRegular
                                        : AppThemes.greyLight,
                                    width: 2,
                                  ),
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        AppText.title(
                                          text: categoria.nome,
                                        ),
                                        AppText.description(
                                          text: categoria.descricao,
                                        ),
                                        AppText.description(
                                          text: '${categoria.quantidade} perguntas',
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
                                    if (categoria.isPremium && !controller.userIsPremium)
                                      const Icon(
                                        Icons.lock,
                                        color: AppThemes.primaryRegular,
                                      ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: controller.isCategoriaSelected(
                                                categoria.id)
                                            ? AppThemes.primaryRegular
                                            : AppThemes.greyLight,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 21,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      AppButtons.buttonWithDisable(
                        context: context,
                        title: 'Continuar',
                        enable: controller.hasCategoriasSelected,
                        isLoading: controller.isLoadingButton,
                        onTap: () {
                          Get.toNamed(AppRoutes.perguntasBiblicasLevel,
                              arguments: {
                                'listIdsSelecteds': controller.listIdsSelecteds
                              });
                        },
                      ),
                      const SizedBox(
                        height: 30,
                      )
                    ],
                  ),
          );
        });
  }
} 