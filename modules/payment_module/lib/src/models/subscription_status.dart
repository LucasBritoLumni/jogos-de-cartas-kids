/// Enum que define os possíveis estados de uma assinatura
enum SubscriptionStatus {
  /// Assinatura ativa e válida
  active,
  
  /// Assinatura expirada
  expired,
  
  /// Assinatura cancelada mas ainda no período válido
  gracePeriod,
  
  /// Assinatura em período de teste
  trial,
  
  /// Usuário não possui assinatura
  notSubscribed,
  
  /// Erro ao verificar status da assinatura
  error,
  
  /// Status desconhecido ou indefinido
  unknown
}

/// Extensão para facilitar a conversão de SubscriptionStatus para string
extension SubscriptionStatusExtension on SubscriptionStatus {
  /// Retorna uma mensagem amigável sobre o status atual
  String get message {
    switch (this) {
      case SubscriptionStatus.active:
        return 'Assinatura ativa';
      case SubscriptionStatus.expired:
        return 'Assinatura expirada';
      case SubscriptionStatus.gracePeriod:
        return 'Assinatura em período de carência';
      case SubscriptionStatus.trial:
        return 'Período de teste';
      case SubscriptionStatus.notSubscribed:
        return 'Você não possui uma assinatura ativa';
      case SubscriptionStatus.error:
        return 'Erro ao verificar assinatura';
      case SubscriptionStatus.unknown:
        return 'Status de assinatura desconhecido';
    }
  }
} 