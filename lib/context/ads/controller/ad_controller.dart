// import 'package:get/get.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:brinca_junto/core/config/ad_config.dart';

// class AdController extends GetxController {
//   static AdController get to => Get.find();
  
//   bool isPremium = false;
//   int cardCount = 0;
  
//   BannerAd? bannerAd;
//   InterstitialAd? interstitialAd;
//   NativeAd? nativeAd;
  
//   @override
//   void onInit() async {
//     super.onInit();
//     await loadPremiumStatus();
//     if (!isPremium) {
//       initializeAds();
//     }
//   }
  
//   Future<void> loadPremiumStatus() async {
//     final prefs = await SharedPreferences.getInstance();
//     isPremium = prefs.getBool('is_premium') ?? false;
//     update();
//   }
  
//   void initializeAds() {
//     // Inicializar banner ad
//     bannerAd = BannerAd(
//       adUnitId: AdConfig.getBannerAdUnitId(),
//       size: AdSize.banner,
//       request: const AdRequest(),
//       listener: BannerAdListener(
//         onAdLoaded: (ad) => print('Banner ad loaded'),
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           print('Banner ad failed to load: $error');
//         },
//       ),
//     );
    
//     // Carregar banner ad
//     bannerAd?.load();
    
//     // Inicializar interstitial ad
//     InterstitialAd.load(
//       adUnitId: AdConfig.getInterstitialAdUnitId(),
//       request: const AdRequest(),
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (ad) {
//           interstitialAd = ad;
//           print('Interstitial ad loaded');
//         },
//         onAdFailedToLoad: (error) {
//           print('Interstitial ad failed to load: $error');
//         },
//       ),
//     );
    
//     // Inicializar native ad
//     nativeAd = NativeAd(
//       adUnitId: AdConfig.getNativeAdUnitId(),
//       factoryId: 'listTile',
//       request: const AdRequest(),
//       listener: NativeAdListener(
//         onAdLoaded: (ad) => print('Native ad loaded'),
//         onAdFailedToLoad: (ad, error) {
//           ad.dispose();
//           print('Native ad failed to load: $error');
//         },
//       ),
//     );
    
//     // Carregar native ad
//     nativeAd?.load();
//   }
  
//   void incrementCardCount() {
//     if (isPremium) return;
    
//     cardCount++;
//     if (cardCount % 5 == 0) {
//       showInterstitialAd();
//     }
//     update();
//   }
  
//   void showInterstitialAd() {
//     if (interstitialAd != null) {
//       interstitialAd!.show();
//     }
//   }
  
//   void disposeAds() {
//     bannerAd?.dispose();
//     interstitialAd?.dispose();
//     nativeAd?.dispose();
//   }
  
//   @override
//   void onClose() {
//     disposeAds();
//     super.onClose();
//   }
// } 