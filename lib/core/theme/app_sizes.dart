import 'package:flutter/material.dart';

class AppSizes {
  // نقوم بإنشاء مُشيد خاص (Private Constructor)
  // لمنع أخذ نسخة (Instance) من هذا الكلاس، حيث أن جميع المتغيرات Static
  AppSizes._();

  // ----------------------------------------------------
  // 1. هوامش ومسافات (Paddings & Margins)
  // ----------------------------------------------------
  static const double p4 = 4.0;
  static const double p8 = 8.0;
  static const double p12 = 12.0;
  static const double p16 = 16.0;
  static const double p20 = 20.0;
  static const double p24 = 24.0;
  static const double p32 = 32.0;
  static const double p48 = 48.0;
  static const double p64 = 64.0;

  // ----------------------------------------------------
  // 2. أحجام الأيقونات (Icon Sizes)
  // ----------------------------------------------------
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 28.0;
  static const double iconExtraLarge = 48.0;

  // ----------------------------------------------------
  // 3. انحناء الحواف (Border Radius)
  // ----------------------------------------------------
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge = 24.0;
  static const double lineW1 = 1.0;
  static const double lineW2 = 2.0;
  static const double lineW3 = 3.0;
  static const double lineW4 = 4.0;

  // ----------------------------------------------------
  // 4. قياسات مخصصة لعناصر محددة في التطبيق
  // ----------------------------------------------------
  static const double appBarHeight = 200.0;
  static const double customButtonSize = 100.0;
  static const double customButtonOffset = -20.0;
  static const double buttonBorderWidth = 2.0;

  // ----------------------------------------------------
  // 5. مساحات فارغة جاهزة (SizedBoxes for Spacing)
  // مفيدة جداً لتجنب كتابة SizedBox في كل مرة بين العناصر
  // ----------------------------------------------------

  // مسافات أفقية (Horizontal)
  static const gapW4 = SizedBox(width: p4);
  static const gapW8 = SizedBox(width: p8);
  static const gapW12 = SizedBox(width: p12);
  static const gapW16 = SizedBox(width: p16);
  static const gapW24 = SizedBox(width: p24);
  static const gapW32 = SizedBox(width: p32);

  // مسافات عمودية (Vertical)
  static const gapH4 = SizedBox(height: p4);
  static const gapH8 = SizedBox(height: p8);
  static const gapH12 = SizedBox(height: p12);
  static const gapH16 = SizedBox(height: p16);
  static const gapH24 = SizedBox(height: p24);
  static const gapH32 = SizedBox(height: p32);
}
