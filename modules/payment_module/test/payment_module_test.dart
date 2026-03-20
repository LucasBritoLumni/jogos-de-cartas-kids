import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:payment_module/payment_module.dart';
import 'package:mocktail/mocktail.dart';

// Mocks
class MockInAppPurchase extends Mock implements InAppPurchase {}
class MockPaymentController extends Mock {}
class MockPurchaseDetails extends Mock implements PurchaseDetails {}

void main() {
  group('SubscriptionPlanModel', () {
    test('deve criar um modelo de plano corretamente', () {
      final plan = SubscriptionPlanModel(
        id: 'premium_monthly',
        title: 'Premium Mensal',
        description: 'Acesso a todos os recursos por um mês',
        displayPrice: r'R$19,90',
        rawPrice: 19.90,
        type: SubscriptionType.monthly,
        storeProductId: 'com.example.app.premium_monthly',
        features: ['Recurso 1', 'Recurso 2'],
        trialPeriodDays: 7,
      );

      expect(plan.id, equals('premium_monthly'));
      expect(plan.title, equals('Premium Mensal'));
      expect(plan.displayPrice, equals(r'R$19,90'));
      expect(plan.rawPrice, equals(19.90));
      expect(plan.type, equals(SubscriptionType.monthly));
      expect(plan.features.length, equals(2));
      expect(plan.trialPeriodDays, equals(7));
    });

    test('dois planos são iguais se tiverem mesmo id e storeProductId', () {
      final plan1 = SubscriptionPlanModel(
        id: 'premium_monthly',
        title: 'Premium Mensal',
        description: 'Acesso a todos os recursos por um mês',
        displayPrice: r'R$19,90',
        rawPrice: 19.90,
        type: SubscriptionType.monthly,
        storeProductId: 'com.example.app.premium_monthly',
      );

      final plan2 = SubscriptionPlanModel(
        id: 'premium_monthly',
        title: 'Plano Premium Mensal', // Nome diferente
        description: 'Outra descrição', // Descrição diferente
        displayPrice: r'R$20,00', // Preço diferente
        rawPrice: 20.00, // Preço diferente
        type: SubscriptionType.monthly,
        storeProductId: 'com.example.app.premium_monthly',
      );

      expect(plan1 == plan2, isTrue);
    });
  });

  group('SubscriptionStatus', () {
    test('deve ter mensagens corretas para cada status', () {
      expect(SubscriptionStatus.active.message, equals('Assinatura ativa'));
      expect(SubscriptionStatus.expired.message, equals('Assinatura expirada'));
      expect(SubscriptionStatus.gracePeriod.message, equals('Assinatura em período de carência'));
      expect(SubscriptionStatus.trial.message, equals('Período de teste'));
      expect(SubscriptionStatus.notSubscribed.message, equals('Você não possui uma assinatura ativa'));
      expect(SubscriptionStatus.error.message, equals('Erro ao verificar assinatura'));
      expect(SubscriptionStatus.unknown.message, equals('Status de assinatura desconhecido'));
    });
  });

  group('PurchaseResultModel', () {
    test('deve criar um resultado de sucesso corretamente', () {
      final result = PurchaseResultModel.success(
        message: 'Compra realizada com sucesso',
      );

      expect(result.success, isTrue);
      expect(result.message, equals('Compra realizada com sucesso'));
      expect(result.errorCode, isNull);
    });

    test('deve criar um resultado de erro corretamente', () {
      final result = PurchaseResultModel.error(
        message: 'Falha na compra',
        errorCode: 'purchase_failed',
      );

      expect(result.success, isFalse);
      expect(result.message, equals('Falha na compra'));
      expect(result.errorCode, equals('purchase_failed'));
    });

    test('deve criar um resultado de cancelamento corretamente', () {
      final result = PurchaseResultModel.cancelled();

      expect(result.success, isFalse);
      expect(result.message, equals('Compra cancelada pelo usuário'));
      expect(result.errorCode, equals('user_cancelled'));
    });
  });

  // Testes mais avançados requerem mocks mais complexos para InAppPurchase
  // e outros serviços dependentes. Esse é um conjunto básico para validar
  // os modelos principais.
}
