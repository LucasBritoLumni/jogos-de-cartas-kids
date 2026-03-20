import 'package:brinca_junto/context/games/jogo_da_memoria/categorias/controller/jogo_da_memoria_categorias_controller.dart';
import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/buttons/buttons.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:brinca_junto/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class JogoDaMemoriaCategoriasPage extends StatelessWidget {
  const JogoDaMemoriaCategoriasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JogoDaMemoriaCategoriasController>(
        init: JogoDaMemoriaCategoriasController(),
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
                        padding: const EdgeInsets.all(8.0),
                        child: AppText.description(
                            text:
                                'Selecione quantas categorias você quer, elas irão aparecer de forma aleatória no jogo'),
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
                                        // AppText.description(
                                        //   text: categoria.descricao,
                                        // ),
                                        AppText.description(
                                          text: '${categoria.quantidade} itens',
                                        ),
                                      ],
                                    ),
                                    const Spacer(),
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
                          Get.toNamed(AppRoutes.jogoDaMemoriaLevel,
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
