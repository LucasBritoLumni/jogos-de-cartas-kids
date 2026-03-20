import 'package:brinca_junto/core/controller/main_controller.dart';
import 'package:brinca_junto/context/home/controller/home_controller.dart';
import 'package:get/get.dart';
import 'package:payment_module/payment_module.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

/// Controlador responsável por gerenciar as assinaturas premium do aplicativo
class PaymentSubscriptionController extends GetxController {
  /// Módulo de pagamento para gerenciar assinaturas
  final PaymentModule _paymentModule = PaymentModule();
  
  /// Lista reativa de planos de assinatura disponíveis
  final RxList<SubscriptionPlanModel> plans = <SubscriptionPlanModel>[].obs;
  
  /// Indicador de carregamento
  final RxBool isLoading = false.obs;
  
  /// Status do usuário premium
  final RxBool userIsPremium = false.obs;
  
  /// Mensagem de erro
  final RxString errorMessage = ''.obs;
  
  /// Status atual da assinatura
  final Rx<SubscriptionStatus> currentStatus = SubscriptionStatus.unknown.obs;

  /// Flag para controlar se o módulo já foi inicializado
  bool _isInitialized = false;

  @override
  void onInit() {
    super.onInit();
    _initializePaymentModule();
  }

  /// Inicializa o módulo de pagamento de forma segura
  Future<void> _initializePaymentModule() async {
    if (_isInitialized) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final List<SubscriptionPlanModel> subscriptionPlans = [
        SubscriptionPlanModel(
          id: 'premium_mensal',
          title: 'Premium Mensal',
          description: 'Acesso a todos os recursos premium por um mês',
          displayPrice: r'R$ 4,99',
          rawPrice: 4.99,
          type: SubscriptionType.monthly,
          storeProductId: 'com.jogosdecartas.shots_mensal',
          features: [
            'Todos os jogos liberados',
            'Todas as cartas liberadas',
            'Todos os jogos e cartas futuros liberados'
          ],
          trialPeriodDays: 0,
        ),
        SubscriptionPlanModel(
          id: 'jogos-de-cartas-anual',
          title: 'Premium Anual',
          description: 'Acesso a todos os recursos premium por um Ano',
          displayPrice: r'R$ 29,90',
          rawPrice: 29.90,
          type: SubscriptionType.annual,
          storeProductId: 'com.jogosdecartas.shots_anual',
          features: [
            'Todos os jogos liberados',
            'Todas as cartas liberadas',
            'Todos os jogos e cartas futuros liberados'
          ],
          trialPeriodDays: 0,
        ),
      ];

      final bool initialized = await _paymentModule.initialize(
        subscriptionPlans: subscriptionPlans,
      );

      if (initialized) {
        _isInitialized = true;
        await loadAvailablePlans();
        _setupListeners();
        await checkSubscriptionStatus();
      } else {
        errorMessage.value = 'Falha ao inicializar o módulo de pagamento';
      }
    } catch (e) {
      errorMessage.value = 'Erro ao inicializar: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Carrega os planos de assinatura disponíveis
  Future<void> loadAvailablePlans() async {
    try {
      final availablePlans = await _paymentModule.getAvailablePlans();
      plans.value = availablePlans;
    } catch (e) {
      errorMessage.value = 'Erro ao carregar planos: $e';
    }
  }

  /// Configura os listeners para monitorar resultados de compra e status de assinatura
  void _setupListeners() {
    _paymentModule.purchaseResultStream.listen((result) {
      if (result.success) {
        if (result.verificationToken != null && result.verificationToken!.isNotEmpty) {
          _validateAndActivateSubscription(result);
        } else {
          errorMessage.value = 'Erro na validação da compra: Token de verificação ausente';
          Get.snackbar(
            'Erro',
            'Erro na validação da compra',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      } else if (result.message.toLowerCase().contains('processando')) {
        // Não é um erro, apenas um status de processamento
        Get.snackbar(
          'Processando',
          'Seu pagamento está sendo processado...',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } else {
        errorMessage.value = result.message;
        Get.snackbar(
          'Erro',
          result.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    });

    _paymentModule.subscriptionStatusStream.listen((status) {
      currentStatus.value = status;
      _updatePremiumStatus(status);
    });
  }

  /// Atualiza o status premium do usuário com base no status da assinatura
  void _updatePremiumStatus(SubscriptionStatus status) {
    switch (status) {
      case SubscriptionStatus.active:
      case SubscriptionStatus.trial:
        userIsPremium.value = true;
        break;
      case SubscriptionStatus.expired:
      case SubscriptionStatus.notSubscribed:
      case SubscriptionStatus.error:
      case SubscriptionStatus.unknown:
        userIsPremium.value = false;
        break;
      case SubscriptionStatus.gracePeriod:
        userIsPremium.value = true;
        break;
    }
  }

  /// Valida e ativa a assinatura após uma compra bem-sucedida
  Future<void> _validateAndActivateSubscription(PurchaseResultModel result) async {
    try {
      if (result.verificationToken != null && result.verificationToken!.isNotEmpty) {
        await setPlanInMemorie();
        Get.back();

        Get.snackbar(
          'Sucesso!',
          'Assinatura realizada com sucesso!',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        throw Exception('Token de verificação inválido');
      }
    } catch (e) {
      errorMessage.value = 'Erro na validação da assinatura: $e';
      Get.snackbar(
        'Erro',
        'Erro na validação da assinatura',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Realiza a assinatura de um plano específico
  Future<void> subscribe(String planId) async {
    if (!_isInitialized) {
      await _initializePaymentModule();
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      await _paymentModule.subscribe(planId);
    } catch (e) {
      errorMessage.value = 'Erro ao assinar: $e';
      Get.snackbar(
        'Erro',
        'Erro ao processar assinatura: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Restaura compras anteriores do usuário
  Future<void> restorePurchases() async {
    if (!_isInitialized) {
      await _initializePaymentModule();
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      
      final currentStatus = await _paymentModule.getSubscriptionStatus();
      if (currentStatus == SubscriptionStatus.active) {
        Get.snackbar(
          'Aviso',
          'Você já possui uma assinatura ativa',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      await _paymentModule.restorePurchases();
      
      final newStatus = await _paymentModule.getSubscriptionStatus();
      if (newStatus != SubscriptionStatus.active) {
        Get.snackbar(
          'Aviso',
          'Nenhuma assinatura válida encontrada para restaurar',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      errorMessage.value = 'Erro ao restaurar compras: $e';
      Get.snackbar(
        'Erro',
        'Erro ao restaurar compras: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Verifica o status atual da assinatura do usuário
  Future<void> checkSubscriptionStatus() async {
    if (!_isInitialized) {
      await _initializePaymentModule();
    }

    try {
      final status = await _paymentModule.getSubscriptionStatus();
      currentStatus.value = status;
      _updatePremiumStatus(status);
    } catch (e) {
      errorMessage.value = 'Erro ao verificar status da assinatura: $e';
    }
  }

  /// Abre a página de gerenciamento de assinatura na loja apropriada
  Future<void> manageSubscription() async {
    try {
      const String playStoreUrl = 'https://play.google.com/store/account/subscriptions';
      const String appStoreUrl = 'https://apps.apple.com/account/subscriptions';

      final String url = GetPlatform.isAndroid ? playStoreUrl : appStoreUrl;

      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        Get.snackbar(
          'Erro',
          'Não foi possível abrir a página de gerenciamento de assinatura',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Erro',
        'Erro ao abrir página de gerenciamento: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Salva o status premium do usuário na memória
  Future<void> setPlanInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    await prefs.setBool('p-qwe', true);
    userIsPremium.value = true;
    Get.find<MainController>().getUserInMemory();
    Get.find<HomeController>().onInit();
    update();
  }
}
