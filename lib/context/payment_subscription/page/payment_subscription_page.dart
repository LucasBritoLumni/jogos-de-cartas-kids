import 'package:brinca_junto/core/components/appbar/appbar.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:payment_module/payment_module.dart';
import '../controller/payment_subscription_controller.dart';

class PaymentSubscriptionPage extends GetView<PaymentSubscriptionController> {
  const PaymentSubscriptionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.bgPrimary,
      appBar: AppAppBar.appBarBack(
        title: 'Assinatura Premium',
        onTap: () {
          Get.back();
        },
        actions: [
          IconButton(
            icon: const Icon(Icons.restore, color: AppThemes.white),
            onPressed: () {
              Get.dialog(
                AlertDialog(
                  title: const Text('Restaurar Compras'),
                  content: const Text(
                    'Deseja restaurar suas compras anteriores? Isso é útil se você reinstalou o aplicativo ou está usando em um novo dispositivo.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        controller.restorePurchases();
                      },
                      child: const Text('Restaurar'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Restaurar Compras',
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: AppThemes.white),
            onPressed: () {
              Get.dialog(
                AlertDialog(
                  title: const Text('Gerenciar Assinatura'),
                  content: const Text(
                    'Você será redirecionado para a loja de aplicativos para gerenciar sua assinatura. Lá você pode cancelar ou modificar seu plano.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancelar'),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.back();
                        controller.manageSubscription();
                      },
                      child: const Text('Gerenciar'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Gerenciar Assinatura',
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: controller.loadAvailablePlans,
                    child: const Text('Tentar Novamente'),
                  ),
                ],
              ),
            );
          }

          if (controller.plans.isEmpty) {
            return const Center(
              child: Text('Nenhum plano disponível no momento.'),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(21.0),
            children: [
              SizedBox(
                height: 250,
                child: Image.asset('assets/images/coins.png'),
              ),
              Center(
                child: AppText.title(
                  text: 'Promoção de lançamento',
                  fontSize: 21,
                ),
              ),
              const SizedBox(height: 15),
              AppText.description(
                textAlign: TextAlign.center,
                text:
                    'Aproveite a promoção de lançamento com 50% de desconto. Mas corra, que é por tempo limitado',
              ),
              const SizedBox(height: 33),
              ...controller.plans.map((plan) {
                return Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 21),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(color: AppThemes.primaryRegular),
                        color: AppThemes.bgCard,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            AppText.title(
                              text: plan.title,
                              fontSize: 21,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText.description(text: 'De: '),
                                AppText.description(
                                  text:
                                      'R\$${(plan.rawPrice * 2).toStringAsFixed(2)}/${plan.type == SubscriptionType.monthly ? 'Mensal' : 'Anual'}',
                                  decoration: TextDecoration.lineThrough,
                                  fontSize: 18,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText.title(
                                  text: 'Por: ',
                                  fontSize: 21,
                                  color: AppThemes.primaryRegular,
                                ),
                                AppText.title(
                                  text:
                                      'R\$${(plan.rawPrice).toStringAsFixed(2)}/${plan.type == SubscriptionType.monthly ? 'Mensal' : 'Anual'}',
                                  fontSize: 21,
                                  color: AppThemes.primaryRegular,
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Column(
                                  children: [
                                    ElevatedButton(
                                      onPressed: () =>
                                          controller.subscribe(plan.id),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            AppThemes.primaryRegular,
                                        minimumSize:
                                            const Size(double.infinity, 50),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: controller.isLoading.value
                                          ? const CircularProgressIndicator(
                                              color: Colors.white)
                                          : const Text(
                                              'ASSINAR AGORA',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(9),
                            bottomLeft: Radius.circular(9),
                          ),
                          color: AppThemes.primaryRegular,
                        ),
                        child: AppText.title(
                          text: '   50% off   ',
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
              const SizedBox(height: 21),
              Center(
                child: AppText.title(
                  text: 'Vantagens de',
                  fontSize: 21,
                ),
              ),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText.title(text: 'ser ', fontSize: 21),
                    AppText.title(
                      text: 'Premium',
                      fontSize: 21,
                      color: AppThemes.primaryRegular,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 21),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppText.description(text: 'Grátis'),
                  const SizedBox(width: 21),
                  AppText.title(text: 'Premium'),
                ],
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: controller.plans.first.features.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final feature = controller.plans.first.features[index];
                  return Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Container(
                      decoration: BoxDecoration(
                        color: index % 2 == 0
                            ? AppThemes.bgSecundary
                            : AppThemes.bgPrimary,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: AppText.title(text: feature),
                            ),
                            const Icon(
                              FontAwesomeIcons.xmark,
                              color: AppThemes.errorRegular,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.check_circle,
                              color: AppThemes.primaryRegular,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        }),
      ),
    );
  }
}
