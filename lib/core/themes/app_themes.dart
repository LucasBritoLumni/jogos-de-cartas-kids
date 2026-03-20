import 'package:flutter/material.dart';

class AppThemes {
  static const Color primaryDark = Color(0xFF1a1a1a);
  static const Color primaryRegular = Color(0xFFfec21b);
  static Color primaryLight = const Color(0xFFfec21b).withOpacity(0.60);
  static Color primaryLightest = const Color(0xFFfec21b).withOpacity(0.30);
  static Color primaryLightestBgCard =
      const Color(0xFF06BE51).withOpacity(0.10);

  //Secondary Colors
  static const Color secundaryDarker = Color(0xFF655209);
  static const Color secundaryDark = Color.fromARGB(255, 179, 161, 0);
  static const Color secundaryRegular = Color.fromARGB(255, 232, 197, 24);
  static Color secundaryLight = const Color(0xFFFFCB03).withOpacity(0.60);
  static Color secundaryLightest = const Color(0xFFFFCB03).withOpacity(0.30);

  static const Color tertiaryDark = Color.fromARGB(255, 12, 0, 104);
  static const Color tertiaryRegular = Color.fromARGB(255, 0, 24, 143);

  //Neutral Colors
  static const Color greyDarkest2 = Color.fromARGB(255, 39, 39, 39);
  static const Color greyDarkest = Color(0xFF363636);
  static const Color greyDarker = Color(0xFF666666);
  static const Color greyDark = Color(0xFFABABAB);
  static const Color greyRegular = Color(0xFFC7C7C7);
  static const Color greyLight = Color(0xFFE6E6E6);
  static const Color greyLightest = Color(0xFFF2F2F2);
  static const Color greyLightestMore = Color.fromARGB(255, 247, 247, 247);
  static const Color white = Color(0xFFFFFFFF);
  static const Color dark = Color(0xFF1a1a1a);
  static Color white75 = const Color(0xFFFFFFFF).withOpacity(0.75);
  static Color white50 = const Color(0xFFFFFFFF).withOpacity(0.50);
  static Color white25 = const Color(0xFFFFFFFF).withOpacity(0.25);

  //Return Colors
  static const Color successDark = Color(0xFF458723);
  static const Color successRegular = Color(0xFF63C132);
  static Color successLightest = const Color(0xFF63C132).withOpacity(0.30);
  static Color successLight = const Color(0xFF63C132).withOpacity(0.60);
  static const Color errorDark = Color(0xFF630515);
  static const Color errorRegular = Color(0xFFF50D35);
  static Color errorLight = const Color(0xFFF50D35).withOpacity(0.60);
  static Color errorLightest = const Color(0xFFF50D35).withOpacity(0.30);
  static const Color warningDark = Color(0xFFCC8645);
  static const Color warningRegular = Color(0xFFFFA756);
  static Color warningLight = const Color(0xFFFFA756).withOpacity(0.60);
  static Color warningLightest = const Color(0xFFFFA756).withOpacity(0.30);

  //Other Colors

  static const Color pinkDarker = Color(0xFF630B43);
  static const Color pinkDark = Color(0xFFC91688);
  static const Color pinkRegular = Color(0xFFF61CA7);
  static Color pinkLight = const Color(0xFFF61CA7).withOpacity(0.60);
  static Color pinkLightest = const Color(0xFFF61CA7).withOpacity(0.30);
  static const Color orangeDarker = Color(0xFF631F0A);
  static const Color orangeDark = Color(0xFFC93E14);
  static const Color orangeRegular = Color(0xFFFF511A);
  static Color orangeLight = const Color(0xFFFF511A).withOpacity(0.60);
  static Color orangeLightest = const Color(0xFFFF511A).withOpacity(0.30);
  static Color tealDarker = const Color(0xFF0B8F70);
  static Color tealRegular = const Color(0xFF19CFA3);
  static Color blueRegular = const Color.fromARGB(255, 24, 50, 220);
  static Color tealLightest = const Color(0xFF19CFA3).withOpacity(0.30);

  static Color paperNatural = const Color(0xFFFDF6E3);
  static Color paperCreamLight = const Color(0xFFFFF8E1);
  static Color paperOffWhite = const Color(0xFFFAF9F6);
  static Color paperSand = const Color(0xFFF5F0DC);

  static Color textBookGrey = const Color(0xFF4A4A4A);
  static Color textBrownLight = const Color(0xFF5D4037);
  static Color textBlackLight = const Color(0xFF333333);

// 🌗 Tema Claro e Noturno

// Você pode ainda oferecer dois modos:
// 	•	Modo Leitura Claro: fundo bege claro + texto cinza/marrom
// 	•	Modo Noturno: fundo #1B1B1B com texto #E0DCC5 (simula papel antigo sob pouca luz)

  //Text Colors
  static Color get title => const Color(0xFF1a1a1a);
  static Color get textPrimary => const Color(0xFF1a1a1a);
  static Color get textSecundary => const Color.fromARGB(255, 54, 54, 54);

  //Icons
  static const Color iconInteractionPrimary = primaryRegular;
  static const Color iconInteractionSecundary = secundaryRegular;
  static Color get iconPrimary => dark;
  static Color get iconCategory => greyDarkest2;
  static const Color iconSecunday = greyLightestMore;

  static Color get bgPrimary => const Color(0xFFf5f6f8);
  static Color get bgSecundary => white;
  static Color get bgTerciary => const Color(0xFFf7f7f7);
  static Color get bgCard => white;

  // static const Color darkBgPrimary = Color(0xFF222B34);

  static const Color darkBgSecunday = Color(0xFF2E3841);
  static Color lightBgPrimary = const Color(0xFFFFFFFF).withOpacity(0.60);
  static Color lightBgSecunday = const Color(0xFFF2F2F2).withOpacity(0.30);

  ///btn
  static const Color buttonEnablePrimary = primaryRegular;
  static const Color buttonEnableSecundary = secundaryRegular;
  static const Color buttonDisable = greyLight;

  static String font1 = "Baloo2";

  // light theme

  static final ThemeData lightTheme = ThemeData(
      primaryColor: primaryDark,
      scaffoldBackgroundColor: bgPrimary,
      brightness: Brightness.light,
      appBarTheme: AppBarTheme(backgroundColor: bgPrimary),
      iconTheme: const IconThemeData(color: dark),
      cardColor: bgSecundary,
      cardTheme: CardTheme(color: bgSecundary));
}
