import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:testflutter/appicons_icons.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';
import 'package:testflutter/features/home/presentation/cubit/service_toggle_cubit.dart';

// تأكد من تغيير نوع الإرجاع إلى PreferredSizeWidget
PreferredSizeWidget buildAppBar(BuildContext context) {
  return PreferredSize(
    preferredSize: const Size.fromHeight(
      65.0,
    ), // يمكنك زيادة أو تقليل الارتفاع بالبيكسل هنا
    child: SafeArea(
      child: Container(
        color: Colors.transparent,
        // هذا السطر يتحكم في المسافة الجانبية الكلية (الهوامش) من الشاشة
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.p12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // --- 1. زر البداية (Leading - Exit/Back) ---
            Align(
              alignment: AlignmentGeometry.centerStart,
              child: SizedBox(
                // width: 35,
                // height: 35,
                child: (context.watch<ServiceToggleCubit>().ishome())
                    ? IconButton(
                        onPressed: () {
                          print("Exit");
                          Navigator.pop(context);
                        },
                        icon: SvgPicture.asset(
                          "assets/ficons/arrow_back_curved.svg",
                          width: AppSizes.iconLarge,
                        ),
                      )
                    : IconButton(
                        onPressed: () {
                          context.read<ServiceToggleCubit>().goBack();
                          print('back');
                        },
                        icon: Icon(
                          Symbols.keyboard_arrow_left,
                          size: AppSizes.iconLarge,
                          weight: 300,
                          color: Colors.black,
                        ),
                      ),
              ),
            ),

            // --- 2. العنوان (Title) ---
            Align(
              alignment: Alignment.center,
              // استخدام Align يضمن بقاء النص في المنتصف الهندسي للشاشة
              // بغض النظر عن حجم الأزرار الجانبية
              child: SvgPicture.asset(
                "assets/ficons/logo2.svg",
                height: AppSizes.iconLarge,
              ),
            ),

            // --- 3. الإجراءات (Actions - Notifications) ---
            Align(
              alignment: AlignmentGeometry.centerEnd,
              child: Container(
                width: 85,
                // color: Colors.amber,
                child: Stack(
                  children: [
                    Align(
                      alignment: AlignmentGeometry.centerEnd,

                      child: IconButton(
                        onPressed: () {},
                        icon: SvgPicture.asset(
                          "assets/ficons/menu_bars_simple.svg",
                          height: AppSizes.iconMedium - 3,
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentGeometry.centerStart,
                      child: IconButton(
                        onPressed: () {},
                        icon: SvgPicture.asset(
                          "assets/ficons/notification_bell_simple.svg",
                          height: AppSizes.iconLarge + 3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
