import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../models/models.dart';
import '../services/services.dart';

/// Controller responsável por orquestrar as operações de pagamento
class PaymentController {
  /// Singleton instance
  static final PaymentController _instance = PaymentController._();
  
  /// Retorna a instância única do controller
  factory PaymentController() => _instance;
  
  PaymentController._();

  /// Serviço de compras in-app
  final InAppPurchaseService _purchaseService = InAppPurchaseService();
  
  /// IDs dos produtos de assinatura configurados
  final List<String> _subscriptionProductIds = [];
  
  /// Planos de assinatura disponíveis
  final List<SubscriptionPlanModel> _subscriptionPlans = [];
  
  /// Status atual da assinatura
  SubscriptionStatus _currentStatus = SubscriptionStatus.unknown;
  
  /// Stream controller para notificar mudanças nos planos disponíveis
  final StreamController<List<SubscriptionPlanModel>> _plansController = 
      StreamController<List<SubscriptionPlanModel>>.broadcast();
  
  /// Mapeamento entre IDs de produtos da loja e planos de assinatura
  final Map<String, SubscriptionPlanModel> _productIdToPlan = {};

  /// Stream de planos de assinatura atualizados
  Stream<List<SubscriptionPlanModel>> get plansStream => _plansController.stream;
  
  /// Stream de resultados de compra
  Stream<PurchaseResultModel> get purchaseResultStream => _purchaseService.purchaseResultStream;
  
  /// Stream de status de assinatura
  Stream<SubscriptionStatus> get subscriptionStatusStream => _purchaseService.subscriptionStatusStream;
  
  /// Status atual da assinatura
  SubscriptionStatus get currentStatus => _currentStatus;
  
  /// Lista de planos de assinatura disponíveis
  List<SubscriptionPlanModel> get availablePlans => List.unmodifiable(_subscriptionPlans);

  /// Inicializa o controller com os planos de assinatura
  Future<bool> initialize({
    required List<SubscriptionPlanModel> subscriptionPlans,
  }) async {
    if (subscriptionPlans.isEmpty) {
      debugPrint('Nenhum plano de assinatura fornecido para inicialização');
      return false;
    }
    
    // Salvar planos
    _subscriptionPlans.clear();
    _subscriptionPlans.addAll(subscriptionPlans);
    
    // Extrair IDs de produtos para consulta nas lojas
    _subscriptionProductIds.clear();
    for (final plan in subscriptionPlans) {
      _subscriptionProductIds.add(plan.storeProductId);
      _productIdToPlan[plan.storeProductId] = plan;
    }
    
    // Inicializar serviço de compras
    final bool initialized = await _purchaseService.initialize();
    if (!initialized) {
      debugPrint('Falha ao inicializar serviço de compras in-app');
      return false;
    }
    
    // Configurar listeners
    _setupListeners();
    
    // Carregar produtos das lojas
    await _loadProducts();
    
    // Verificar status inicial de assinatura
    await checkSubscriptionStatus();
    
    return true;
  }

  /// Configura os listeners para eventos de compra e status
  void _setupListeners() {
    _purchaseService.subscriptionStatusStream.listen((status) {
      _currentStatus = status;
    });
  }

  /// Carrega produtos das lojas
  Future<List<ProductDetails>> _loadProducts() async {
    final products = await _purchaseService.loadProducts(_subscriptionProductIds);
    
    if (products.isNotEmpty) {
      // Atualizar informações de preço dos planos com dados reais da loja
      _updatePlansWithStoreInfo(products);
      
      // Notificar sobre planos atualizados
      _plansController.add(_subscriptionPlans);
    }
    
    return products;
  }

  /// Atualiza informações dos planos com dados das lojas
  void _updatePlansWithStoreInfo(List<ProductDetails> products) {
    for (int i = 0; i < _subscriptionPlans.length; i++) {
      final plan = _subscriptionPlans[i];
      
      try {
        final storeProduct = products.firstWhere(
          (product) => product.id == plan.storeProductId,
        );
        
        // Atualizar informações de preço com dados da loja
        _subscriptionPlans[i] = SubscriptionPlanModel(
          id: plan.id,
          title: plan.title,
          description: plan.description,
          displayPrice: storeProduct.price,
          rawPrice: double.tryParse(
            storeProduct.rawPrice.toString(),
          ) ?? plan.rawPrice,
          type: plan.type,
          storeProductId: plan.storeProductId,
          features: plan.features,
          trialPeriodDays: plan.trialPeriodDays,
        );
      } catch (e) {
        debugPrint('Produto não encontrado na loja: ${plan.storeProductId}');
      }
    }
  }

  /// Inicia o processo de assinatura para um plano específico
  Future<void> subscribe(String planId) async {
    try {
      final plan = _subscriptionPlans.firstWhere((plan) => plan.id == planId);
      await _purchaseService.buySubscription(plan.storeProductId);
    } catch (e) {
      debugPrint('Erro ao iniciar assinatura: $e');
    }
  }

  /// Restaura compras anteriores do usuário
  Future<void> restorePurchases() async {
    await _purchaseService.restorePurchases();
  }

  /// Verifica o status atual da assinatura
  Future<SubscriptionStatus> checkSubscriptionStatus() async {
    _currentStatus = await _purchaseService.checkSubscriptionStatus(_subscriptionProductIds);
    return _currentStatus;
  }

  /// Obtém lista de planos disponíveis
  Future<List<SubscriptionPlanModel>> getAvailablePlans() async {
    if (_subscriptionPlans.isEmpty) {
      await _loadProducts();
    }
    
    return _subscriptionPlans;
  }

  /// Libera recursos ao encerrar o controller
  void dispose() {
    _plansController.close();
  }
} 