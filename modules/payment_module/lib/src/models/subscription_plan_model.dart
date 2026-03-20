

/// Enum que define os tipos de assinatura disponíveis
enum SubscriptionType {
  monthly,
  quarterly,
  semiannual,
  annual
}

/// Modelo que representa um plano de assinatura
class SubscriptionPlanModel {
  /// Identificador único do plano
  final String id;
  
  /// Título do plano de assinatura
  final String title;
  
  /// Descrição detalhada do plano
  final String description;
  
  /// Preço do plano formatado para exibição
  final String displayPrice;
  
  /// Valor do plano (como double para cálculos)
  final double rawPrice;
  
  /// Tipo de assinatura
  final SubscriptionType type;
  
  /// Identificador do produto na loja (App Store/Google Play)
  final String storeProductId;
  
  /// Recursos incluídos neste plano
  final List<String> features;
  
  /// Período de teste gratuito em dias (0 se não tiver)
  final int trialPeriodDays;

  SubscriptionPlanModel({
    required this.id,
    required this.title,
    required this.description,
    required this.displayPrice,
    required this.rawPrice,
    required this.type,
    required this.storeProductId,
    this.features = const [],
    this.trialPeriodDays = 0,
  });

  @override
  String toString() {
    return 'SubscriptionPlanModel(id: $id, title: $title, price: $displayPrice, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    
    return other is SubscriptionPlanModel &&
      other.id == id &&
      other.storeProductId == storeProductId;
  }

  @override
  int get hashCode => id.hashCode ^ storeProductId.hashCode;
} 