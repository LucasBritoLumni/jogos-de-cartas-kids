import 'dart:async';

import 'package:flutter/foundation.dart';

import 'controllers/controllers.dart';
import 'models/models.dart';

/// Classe principal do módulo de pagamento
class PaymentModule {
  /// Singleton instance
  static final PaymentModule _instance = PaymentModule._();
  
  /// Retorna a instância única do módulo
  factory PaymentModule() => _instance;
  
  PaymentModule._();

  /// Flag para verificar se o módulo foi inicializado
  bool _isInitialized = false;
  
  /// Controller de pagamento
  final PaymentController _paymentController = PaymentController();
  
  /// Define se o módulo foi inicializado
  bool get isInitialized => _isInitialized;
  
  /// Método de inicialização do módulo
  /// 
  /// Deve ser chamado antes de usar o módulo, idealmente logo no início do app
  Future<bool> initialize({
    required List<SubscriptionPlanModel> subscriptionPlans,
  }) async {
    if (_isInitialized) {
      debugPrint('PaymentModule já inicializado');
      return true;
    }
    
    final bool success = await _paymentController.initialize(
      subscriptionPlans: subscriptionPlans,
    );
    
    _isInitialized = success;
    return success;
  }

  /// Inicia o processo de assinatura para um plano específico
  /// 
  /// [planId] - ID do plano que o usuário quer assinar
  Future<void> subscribe(String planId) async {
    _checkInitialization();
    await _paymentController.subscribe(planId);
  }

  /// Retorna a lista de planos disponíveis
  Future<List<SubscriptionPlanModel>> getAvailablePlans() async {
    _checkInitialization();
    return await _paymentController.getAvailablePlans();
  }

  /// Retorna o status atual da assinatura
  Future<SubscriptionStatus> getSubscriptionStatus() async {
    _checkInitialization();
    return await _paymentController.checkSubscriptionStatus();
  }

  /// Restaura compras anteriores
  Future<void> restorePurchases() async {
    _checkInitialization();
    await _paymentController.restorePurchases();
  }

  /// Stream de planos de assinatura
  Stream<List<SubscriptionPlanModel>> get plansStream {
    _checkInitialization();
    return _paymentController.plansStream;
  }

  /// Stream de resultados de compras
  Stream<PurchaseResultModel> get purchaseResultStream {
    _checkInitialization();
    return _paymentController.purchaseResultStream;
  }

  /// Stream de status de assinatura
  Stream<SubscriptionStatus> get subscriptionStatusStream {
    _checkInitialization();
    return _paymentController.subscriptionStatusStream;
  }

  /// Verifica se o módulo foi inicializado e lança exceção caso não tenha sido
  void _checkInitialization() {
    if (!_isInitialized) {
      throw Exception('PaymentModule não inicializado. Chame PaymentModule().initialize() primeiro.');
    }
  }
} 