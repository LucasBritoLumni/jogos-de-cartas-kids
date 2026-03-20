import 'package:flutter/material.dart';
import 'package:brinca_junto/core/components/text/text.dart';
import 'package:brinca_junto/core/themes/app_themes.dart';

class AppLogo {
  static Widget logo({double? width, double? height}) {
    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/BrincaJuntoLogo.png'),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

  // static Widget logoHorizontal({double? width, double? sizeText}) {
  //   final String title = 'Pátria Kids';
  //   final List<Color> letterColors = [
  //     Colors.green,
  //     Colors.yellow[700]!,
  //     Colors.blue,
  //   ];
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.start,
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       // Primeira linha: "Pátria"
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: List.generate(6, (index) {
  //           return AppText.title(
  //             text: title[index],
  //             fontSize: sizeText,

  //             color: letterColors[index % letterColors.length],
  //           );
  //         }),
  //       ),
  //       const SizedBox(width: 3),
  //       Image.asset(
  //         'assets/images/bandeira.png',
  //         width: width,
  //       ),
  //       const SizedBox(width: 3),
  //       // Segunda linha: Bandeira + "Kids"
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Row(
  //             children: List.generate(4, (index) {
  //               return AppText.title(
  //                 text: title[index + 7],
  //                 fontSize: sizeText,
  //                 color: letterColors[(index + 7) % letterColors.length],
  //               );
  //             }),
  //           )
  //         ],
  //       )
  //     ],
  //   );
  // }

  static Widget short() {
    return Center(
      child: Row(
        children: [
          Column(
            children: [
              AppText.title(text: 'Brinca Junto', fontSize: 28, height: 0.8),
              Container(
                height: 3,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  color: AppThemes.primaryRegular,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
