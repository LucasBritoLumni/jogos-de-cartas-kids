// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:brinca_junto/feature/ads/controller/ad_controller.dart';

// class NativeAdWidget extends StatelessWidget {
//   const NativeAdWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final adController = AdController.to;
    
//     if (adController.isPremium || adController.nativeAd == null) {
//       return const SizedBox.shrink();
//     }
    
//     return Container(
//       height: 120,
//       padding: const EdgeInsets.all(8),
//       child: AdWidget(ad: adController.nativeAd!),
//     );
//   }
// } 