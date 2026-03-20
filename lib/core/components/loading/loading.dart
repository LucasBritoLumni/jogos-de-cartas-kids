import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class AppLoading {
  static Widget loading(
      {Color? color = AppThemes.primaryRegular, double? size = 15}) {
    return LoadingAnimationWidget.fourRotatingDots(color: color!, size: size!);
  }

  static Widget appLoadingScaffold({required String title}) {
    return Center(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: SizedBox(
            height: 100,
            width: 100,
            child: Center(
              child: SizedBox(
                width: 50,
                child: loading(size: 33),
              ),
            ),
          ),
        ),
    
        AppText.title(text: title),
      ],
    ));
  }

  ///LOADGIN EFEITO HExagonal
  static Widget loadingHexagonDots(
      {Color? color = AppThemes.primaryRegular, double? size = 15}) {
    return LoadingAnimationWidget.hexagonDots(color: color!, size: size!);
  }
}
