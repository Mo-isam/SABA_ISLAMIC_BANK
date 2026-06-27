import 'dart:math' as math;

import 'package:flutter/material.dart';

class AppColors {
  static const Color white = Color(0xFFFEFEFE);
  static const Color primary = Color(0xFF0A8A4A);
  static const Color sand = Color(0xFFAB975A);
  static const Color white2 = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF3F2F8);
  static const Color background2 = Color(0xffF0F3F8);

  static const Color box = Color.fromARGB(45, 0, 0, 0);

  // نمرر الـ context لمعرفة اتجاه التطبيق
  static BoxShadow customShadow(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BoxShadow(
      color: AppColors.box, // استبدله بلونك
      spreadRadius: -15,
      blurRadius: 10,
      // المحور السيني (X) يتغير: سالب للعربي، وموجب للإنجليزي
      // المحور الصادي (Y) ثابت: دائماً للأسفل
      offset: Offset(isRtl ? 15 : -15, 15),
    );
  }

  static const Color primaryTeal = sand;
  static const Color lightGreen = sand;
  static const Color accentMint = primary;
  static const Color darkTeal = Color.fromRGBO(1, 123, 128, 0.45);
  static const Color backgroundBlur = Color.fromRGBO(226, 232, 237, 0.5);
  // static const Color background = primary;
  static const Color turquoiseGreen = Color.fromRGBO(24, 191, 148, 1);
  static const Color gryList = Color.fromRGBO(244, 250, 250, 1);
  static const Color primaryTextColor = Color.fromRGBO(64, 64, 64, 1);
  static const Color secondaryTextColor = primary;
  static const Color inactiveDotColor = Color.fromRGBO(200, 200, 200, 1);
  static const Color justALine = Color.fromRGBO(112, 112, 112, 1);
  static const Color grey = Color(0xffCECECE);
  // rgba(244, 250, 250, 1)

  static const Color forestGreen = Color(0xff399468);
  static const Color tealGreen = Color(0xff38A47C);
  static const Color skyBlue = Color(0xff3096E2);
  static const Color coralRed = Color(0xffF45656);
  static const Color accentPurple = Color(0xff5947DA);
  static const Color brightBlue = Color(0xff0095EB);

  static const LinearGradient linearGradient = LinearGradient(
    colors: [AppColors.primaryTeal, AppColors.lightGreen],
    transform: GradientRotation(65 * math.pi / 180),
  );
}
