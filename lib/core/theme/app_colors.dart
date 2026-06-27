import 'dart:math' as math;

import 'package:flutter/material.dart';

class AppColors {
  // الوان المشروع الاساسية
  static const Color white = Color(0xFFFEFEFE);
  static const Color primary = Color(0xFF0A8A4A);
  static const Color sand = Color(0xFFAB975A);
  static const Color white2 = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF3F2F8);
  static const Color background2 = Color(0xffF0F3F8);
  static const Color primaryTextColor = Color.fromRGBO(64, 64, 64, 1);
  static const Color grey = Color(0xffCECECE);

  static const Color box = Color.fromARGB(45, 0, 0, 0);

  static BoxShadow customShadow(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BoxShadow(
      color: AppColors.box,
      spreadRadius: -15,
      blurRadius: 10,

      offset: Offset(isRtl ? 15 : -15, 15),
    );
  }

  // old colors
  static const Color backgroundBlur = Color.fromRGBO(226, 232, 237, 0.5);
  static const Color turquoiseGreen = Color.fromRGBO(24, 191, 148, 1);
  static const Color gryList = Color.fromRGBO(244, 250, 250, 1);

  static const Color inactiveDotColor = Color.fromRGBO(200, 200, 200, 1);
  static const Color justALine = Color.fromRGBO(112, 112, 112, 1);

  static const LinearGradient linearGradient = LinearGradient(
    colors: [AppColors.sand, AppColors.sand],
    transform: GradientRotation(65 * math.pi / 180),
  );
}
