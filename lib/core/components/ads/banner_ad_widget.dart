// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:brinca_junto/feature/ads/controller/ad_controller.dart';

// class BannerAdWidget extends StatelessWidget {
//   const BannerAdWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final adController = AdController.to;
    
//     if (adController.isPremium || adController.bannerAd == null) {
//       return const SizedBox.shrink();
//     }
    
//     return Container(
//       alignment: Alignment.center,
//       width: adController.bannerAd!.size.width.toDouble(),
//       height: adController.bannerAd!.size.height.toDouble(),
//       child: AdWidget(ad: adController.bannerAd!),
//     );
//   }
// } 