import 'package:get/get.dart';
import '../controller/payment_subscription_controller.dart';

class PaymentSubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentSubscriptionController>(
      () => PaymentSubscriptionController(),
    );
  }
} 