import 'package:in_app_purchase/in_app_purchase.dart';

/// Modelo para representar o resultado de uma compra
class PurchaseResultModel {
  /// Indica se a compra foi bem-sucedida
  final bool success;
  
  /// Mensagem descritiva sobre o resultado da compra
  final String message;
  
  /// Código de erro, se houver
  final String? errorCode;
  
  /// Detalhes da transação, se disponíveis
  final PurchaseDetails? purchaseDetails;
  
  /// Data da compra, se disponível
  final DateTime? purchaseDate;
  
  /// Token de verificação para validação com servidor, se disponível
  final String? verificationToken;

  PurchaseResultModel({
    required this.success,
    required this.message,
    this.errorCode,
    this.purchaseDetails,
    this.purchaseDate,
    this.verificationToken,
  });

  /// Cria um resultado de sucesso
  factory PurchaseResultModel.success({
    required String message,
    PurchaseDetails? purchaseDetails,
    DateTime? purchaseDate,
    String? verificationToken,
  }) {
    return PurchaseResultModel(
      success: true,
      message: message,
      purchaseDetails: purchaseDetails,
      purchaseDate: purchaseDate,
      verificationToken: verificationToken,
    );
  }

  /// Cria um resultado de erro
  factory PurchaseResultModel.error({
    required String message,
    String? errorCode,
  }) {
    return PurchaseResultModel(
      success: false,
      message: message,
      errorCode: errorCode,
    );
  }

  /// Cria um resultado para compra cancelada pelo usuário
  factory PurchaseResultModel.cancelled() {
    return PurchaseResultModel(
      success: false,
      message: 'Compra cancelada pelo usuário',
      errorCode: 'user_cancelled',
    );
  }

  @override
  String toString() {
    return 'PurchaseResultModel(success: $success, message: $message, errorCode: $errorCode)';
  }
} 