// import 'package:google_mobile_ads/google_mobile_ads.dart';

// class AdConfig {
//   static Future<void> initialize() async {
//     await MobileAds.instance.initialize();
    
//     // IDs de teste para desenvolvimento
//     // Substitua pelos IDs reais em produção
//     const testDeviceIds = ['33BE2250B43518CCDA7DE426D04EE231'];
    
//     // Configurar dispositivos de teste
//     MobileAds.instance.updateRequestConfiguration(
//       RequestConfiguration(testDeviceIds: testDeviceIds),
//     );
//   }
  
//   // IDs de teste para desenvolvimento
//   static const String bannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';
//   static const String interstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';
//   static const String nativeAdUnitId = 'ca-app-pub-3940256099942544/2247696110';
  
//   // IDs reais para produção (substitua quando estiver pronto)
//   static const String productionBannerAdUnitId = 'seu_id_aqui';
//   static const String productionInterstitialAdUnitId = 'seu_id_aqui';
//   static const String productionNativeAdUnitId = 'seu_id_aqui';
  
//   // Retorna o ID correto baseado no ambiente
//   static String getBannerAdUnitId() {
//     return const bool.fromEnvironment('dart.vm.product')
//         ? productionBannerAdUnitId
//         : bannerAdUnitId;
//   }
  
//   static String getInterstitialAdUnitId() {
//     return const bool.fromEnvironment('dart.vm.product')
//         ? productionInterstitialAdUnitId
//         : interstitialAdUnitId;
//   }
  
//   static String getNativeAdUnitId() {
//     return const bool.fromEnvironment('dart.vm.product')
//         ? productionNativeAdUnitId
//         : nativeAdUnitId;
//   }
// } 