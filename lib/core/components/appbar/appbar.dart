import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:brinca_junto/core/components/logo/app_logo.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';

class AppAppBar {
  static appBarBack({
    required void Function()? onTap,
    bool automaticallyImplyLeading = false,
    String? title ,
    List<Widget>? actions,
    Color? bgColor,
  }) {
    return AppBar(
      elevation: 0,
      centerTitle: true,
      backgroundColor: bgColor ?? AppThemes.white,
      title: AppText.title(text: title ?? '', fontSize: 16, color: AppThemes.primaryDark),
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: actions ?? [],
      leading: IconButton(
        icon: const Icon(
          FontAwesomeIcons.arrowLeft,
          size: 21,
          color: AppThemes.primaryDark,
        ),
        onPressed: onTap,
      ),
    );
  }

  static appBarWithBack({
    required String title,
    required void Function() onTap,
    bool? needLogo = true,
    bool automaticallyImplyLeading = false,
    IconButton? widget,
    Color? bgColor,
  }) {
    return AppBar(
      elevation: 0,
      centerTitle: true,
      backgroundColor: bgColor ?? AppThemes.bgSecundary,
      title: needLogo!
          ? Padding(
              padding: const EdgeInsets.only(top: 4),
              child: AppText.title(text: title, fontSize: 16),
            )
          : Container(),
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: widget != null ? [widget] : [],
      leading: IconButton(
        icon: Icon(
          FontAwesomeIcons.arrowLeft,
          size: 21,
          color: AppThemes.iconPrimary,
        ),
        onPressed: onTap,
      ),
    );
  }

  static appBarWithAccount({
    double? elevation = 0,
    required onTap,
  }) {
    return AppBar(
      title: AppLogo.short(),
      elevation: elevation,
      automaticallyImplyLeading: false,
      centerTitle: false,
      backgroundColor: AppThemes.bgPrimary,
      iconTheme: const IconThemeData(color: AppThemes.white),
      actions: [
        InkWell(
          onTap: () {
            // Get.toNamed(AppRoutes.profile);
          },
          child: Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Container(
              decoration: BoxDecoration(
                  color: AppThemes.primaryRegular,
                  borderRadius: BorderRadius.circular(999)),
              child: const Padding(
                padding: EdgeInsets.all(3.0),
                child: Icon(
                  Icons.person,
                  color: AppThemes.white,
                  size: 25,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
