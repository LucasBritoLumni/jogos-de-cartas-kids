import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppCheckBox {
  static whitTextIcon(
      {required bool selected,
      required String text,
      required IconData icon,
      required Function() onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
              color: !selected
                  ? AppThemes.bgPrimary
                  : AppThemes.primaryRegular,
              width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Row(
            children: [
              Icon(icon, size: 21),
              const SizedBox(
                width: 15,
              ),
              AppText.title(text: text)
            ],
          ),
        ),
      ),
    );
  }

  static roundedOrBlock({
    double? height = 15,
    double? width = 15,
    required RxBool selected,
  }) {
    RxBool selecteds = selected;
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          color: selecteds.value ? AppThemes.primaryRegular : null,
          border: Border.all(
              color: selecteds.value
                  ? AppThemes.primaryRegular
                  : AppThemes.greyDark)),
      child: Visibility(
          visible: selecteds.value,
          child: const Center(
              child: Icon(
            Icons.check,
            color: AppThemes.white,
            size: 13,
          ))),
    );
  }
  static roundedOrBlock2({
    double? height = 15,
    double? width = 15,
    required bool selected,
  }) {
   
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          color: selected? AppThemes.primaryRegular : null,
          border: Border.all(
              color: selected
                  ? AppThemes.primaryRegular
                  : AppThemes.greyDark)),
      child: Visibility(
          visible: selected,
          child: const Center(
              child: Icon(
            Icons.check,
            color: AppThemes.white,
            size: 13,
          ))),
    );
  }
}
