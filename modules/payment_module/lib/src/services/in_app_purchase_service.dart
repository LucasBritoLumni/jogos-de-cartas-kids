import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../models/models.dart';

/// Serviço responsável por gerenciar compras in-app e assinaturas
class InAppPurchaseService {
  /// Singleton instance
  static final InAppPurchaseService _instance = InAppPurchaseService._();
  
  /// Retorna a instância única do serviço
  factory InAppPurchaseService() => _instance;
  
  InAppPurchaseService._();

  /// Instância da API de compras in-app
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  
  /// Stream de eventos de compra
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  
  /// Stream controller para notificar sobre resultados de compras
  final StreamController<PurchaseResultModel> _purchaseResultController = 
      StreamController<PurchaseResultModel>.broadcast();
  
  /// Stream controller para notificar sobre atualizações de status de assinatura
  final StreamController<SubscriptionStatus> _subscriptionStatusController = 
      StreamController<SubscriptionStatus>.broadcast();
  
  /// Produtos disponíveis recuperados das lojas
  List<ProductDetails>? _products;
  
  /// Status atual da conexão com as lojas
  bool _isAvailable = false;
  
  /// Flag para indicar se o serviço foi inicializado
  bool _isInitialized = false;

  /// Produtos disponíveis para compra
  List<ProductDetails> get products => _products ?? [];
  
  /// Indica se o serviço de compra está disponível
  bool get isAvailable => _isAvailable;
  
  /// Stream de resultados de compra
  Stream<PurchaseResultModel> get purchaseResultStream => _purchaseResultController.stream;
  
  /// Stream de status de assinatura
  Stream<SubscriptionStatus> get subscriptionStatusStream => _subscriptionStatusController.stream;
  
  /// Verifica se o dispositivo é iOS
  bool get isIOS => Platform.isIOS;
  
  /// Verifica se o dispositivo é Android
  bool get isAndroid => Platform.isAndroid;

  /// Inicializa o serviço de compras in-app
  Future<bool> initialize() async {
    if (_isInitialized) return _isAvailable;
    
    _isAvailable = await _inAppPurchase.isAvailable();
    
    if (!_isAvailable) {
      _subscriptionStatusController.add(SubscriptionStatus.error);
      return false;
    }
    
    // Configurar listener para eventos de compra
    _subscription = _inAppPurchase.purchaseStream.listen(
      _listenToPurchaseUpdated,
      onDone: () {
        _subscription.cancel();
      },
      onError: (error) {
        _purchaseResultController.add(
          PurchaseResultModel.error(
            message: 'Erro ao processar compra: $error',
            errorCode: 'purchase_stream_error',
          ),
        );
      },
    );
    
    _isInitialized = true;
    return true;
  }

  /// Carrega produtos disponíveis para compra a partir de IDs de produtos
  Future<List<ProductDetails>> loadProducts(List<String> productIds) async {
    if (!_isAvailable) {
      return [];
    }
    
    final ProductDetailsResponse response = 
        await _inAppPurchase.queryProductDetails(productIds.toSet());
    
    if (response.notFoundIDs.isNotEmpty) {
      debugPrint('Produtos não encontrados: ${response.notFoundIDs}');
    }
    
    if (response.error != null) {
      debugPrint('Erro ao carregar produtos: ${response.error}');
      return [];
    }
    
    _products = response.productDetails;
    return _products ?? [];
  }

  /// Inicia o processo de compra para um produto
  Future<void> buySubscription(String productId) async {
    if (!_isAvailable) {
      _purchaseResultController.add(
        PurchaseResultModel.error(
          message: 'Serviço de compras não disponível',
          errorCode: 'service_unavailable',
        ),
      );
      return;
    }
    
    final ProductDetails? product = findProductById(productId);
    
    if (product == null) {
      _purchaseResultController.add(
        PurchaseResultModel.error(
          message: 'Produto não encontrado',
          errorCode: 'product_not_found',
        ),
      );
      return;
    }
    
    // Preparar compra
    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: product,
      applicationUserName: null,
    );
    
    try {
      // Iniciar compra de assinatura
      await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
    } catch (e) {
      _purchaseResultController.add(
        PurchaseResultModel.error(
          message: 'Erro ao iniciar compra: $e',
          errorCode: 'purchase_init_error',
        ),
      );
    }
  }

  /// Encontra um produto pelo ID
  ProductDetails? findProductById(String productId) {
    if (_products == null || _products!.isEmpty) {
      return null;
    }
    
    try {
      return _products!.firstWhere((product) => product.id == productId);
    } catch (e) {
      return null;
    }
  }

  /// Restaura compras anteriores do usuário
  Future<void> restorePurchases() async {
    if (!_isAvailable) {
      _purchaseResultController.add(
        PurchaseResultModel.error(
          message: 'Serviço de compras não disponível',
          errorCode: 'service_unavailable',
        ),
      );
      return;
    }
    
    try {
      await _inAppPurchase.restorePurchases();
    } catch (e) {
      _purchaseResultController.add(
        PurchaseResultModel.error(
          message: 'Erro ao restaurar compras: $e',
          errorCode: 'restore_error',
        ),
      );
    }
  }

  /// Verifica o status atual da assinatura
  Future<SubscriptionStatus> checkSubscriptionStatus(List<String> subscriptionIds) async {
    if (!_isAvailable || subscriptionIds.isEmpty) {
      return SubscriptionStatus.unknown;
    }
    
    // Na implementação real, você precisaria verificar o status da assinatura
    // com as plataformas ou com seu backend
    // Esta é uma implementação simplificada
    
    try {
      // Simular verificação de assinatura
      // Em um caso real, você verificaria com as lojas ou seu backend
      return SubscriptionStatus.notSubscribed;
    } catch (e) {
      return SubscriptionStatus.error;
    }
  }

  /// Processa atualizações de compra recebidas do stream
  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      _handlePurchaseUpdate(purchaseDetails);
    }
  }

  /// Processa um evento de atualização de compra
  Future<void> _handlePurchaseUpdate(PurchaseDetails purchaseDetails) async {
    switch (purchaseDetails.status) {
      case PurchaseStatus.pending:
        _purchaseResultController.add(
          PurchaseResultModel(
            success: false,
            message: 'Processando pagamento...',
            purchaseDetails: purchaseDetails,
          ),
        );
        break;
      
      case PurchaseStatus.purchased:
      case PurchaseStatus.restored:
        // Verificar se a compra está validada
        bool valid = await _verifyPurchase(purchaseDetails);
        
        if (valid) {
          // Entregar o produto
          await _deliverProduct(purchaseDetails);
          
          _purchaseResultController.add(
            PurchaseResultModel.success(
              message: purchaseDetails.status == PurchaseStatus.purchased 
                  ? 'Assinatura realizada com sucesso!'
                  : 'Assinatura restaurada com sucesso!',
              purchaseDetails: purchaseDetails,
              purchaseDate: DateTime.now(),
              verificationToken: purchaseDetails.verificationData.serverVerificationData,
            ),
          );
          
          _subscriptionStatusController.add(SubscriptionStatus.active);
        } else {
          _purchaseResultController.add(
            PurchaseResultModel.error(
              message: 'Falha na validação da compra',
              errorCode: 'validation_failed',
            ),
          );
        }
        break;
      
      case PurchaseStatus.error:
        _purchaseResultController.add(
          PurchaseResultModel.error(
            message: 'Erro na compra: ${purchaseDetails.error?.message ?? "Desconhecido"}',
            errorCode: purchaseDetails.error?.code ?? 'unknown_error',
          ),
        );
        break;
      
      case PurchaseStatus.canceled:
        _purchaseResultController.add(PurchaseResultModel.cancelled());
        break;
    }
    
    // Completar a transação
    if (purchaseDetails.pendingCompletePurchase) {
      await _inAppPurchase.completePurchase(purchaseDetails);
    }
  }

  /// Verifica se uma compra é válida
  Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    // Em uma implementação real, você verificaria a validade da compra
    // com seu servidor backend ou com as lojas
    
    // Verificação simplificada para este exemplo
    return purchaseDetails.status == PurchaseStatus.purchased || 
           purchaseDetails.status == PurchaseStatus.restored;
  }

  /// Entrega o produto comprado (ativa a assinatura)
  Future<void> _deliverProduct(PurchaseDetails purchaseDetails) async {
    // Em uma implementação real, você registraria a compra no seu backend
    // e ativaria a assinatura para o usuário
    
    // Neste exemplo, apenas simulamos a ativação
    _subscriptionStatusController.add(SubscriptionStatus.active);
  }

  /// Libera recursos ao encerrar o serviço
  void dispose() {
    _subscription.cancel();
    _purchaseResultController.close();
    _subscriptionStatusController.close();
  }
} 