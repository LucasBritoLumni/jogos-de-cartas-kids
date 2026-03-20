import 'package:flutter/widgets.dart';

class AppSpacer {
  static Widget spacerHeight({double height = 15}) {
    return SizedBox(
      height: height,
    );
  }

  static Widget spacerWidth({double width = 15}) {
    return SizedBox(
      width: width,
    );
  }
}
