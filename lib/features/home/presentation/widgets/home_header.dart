import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';
import 'package:testflutter/features/home/presentation/cubit/service_toggle_cubit.dart';
import 'package:testflutter/features/home/presentation/widgets/service_list_stayle_one.dart';

import 'package:testflutter/l10n/app_localizations.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    String name = "عبد الحكيم محمد أحمد الفقية";
    String imgpath = "assets/ficons/PHOTO.jpg";
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            AppSizes.gapW12,
            InkWell(
              onTap: () {
                print("ادارة الحساب");

                var x = context.read<ServiceToggleCubit>().state.children[12];
                // 1. التقاط النسخة الحالية من الـ Cubit قبل الانتقال
                context.read<ServiceToggleCubit>().setServiceState(x);
                final myServiceCubit = context.read<ServiceToggleCubit>();
                print(x.subtitle);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlocProvider.value(
                      // 2. تمرير النسخة الملتقطة إلى الصفحة الجديدة
                      value: myServiceCubit,
                      child: ServiceListStyleOne(
                        // أو يمكنك الاستغناء عن هذا المتغير كلياً بما أنك تستخدم BlocBuilder بالداخل
                      ),
                    ),
                  ),
                );
              },
              child: SizedBox(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 25, // نصف القطر الكلي (Width 50 / 2)
                      backgroundColor: AppColors.sand, // لون الإطار
                      child: CircleAvatar(
                        radius:
                            23, // نصف القطر الداخلي للصورة (أصغر بمقدار سمك الإطار)
                        backgroundImage: AssetImage(imgpath),
                      ),
                    ),
                    SizedBox(
                      width: 80,
                      child: Text(
                        l10n.accountManagement,
                        softWrap: true,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          overflow: TextOverflow.clip,
                          fontSize: AppFontSize.s10,
                          fontWeight: AppFontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 6),
            SizedBox(
              width: 200,
              child: Text(
                name,
                style: TextStyle(
                  overflow: TextOverflow.clip,

                  color: AppColors.primaryTextColor,
                  fontWeight: AppFontWeight.bold, // Bold
                  fontSize: AppFontSize.s16, // 12pt
                ),
              ),
            ),
          ],
        ),
        Text(
          l10n.welcomeMessage,
          style: TextStyle(
            fontWeight: AppFontWeight.semiBold,
            fontSize: AppFontSize.s12,
          ),
        ),
      ],
    );
  }
}
