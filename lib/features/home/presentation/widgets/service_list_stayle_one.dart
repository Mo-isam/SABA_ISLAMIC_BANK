import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';

import '../../domain/entities/bank_service.dart';
import '../cubit/service_toggle_cubit.dart';

class ServiceListStyleOne extends StatelessWidget {
  const ServiceListStyleOne({super.key});
  // final List bankServiceList;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.ltr;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        bool? is_home = context.read<ServiceToggleCubit>().state.parint?.ishome;

        if (is_home != null) {
          if (is_home) {
            context.read<ServiceToggleCubit>().goBack();
            Navigator.pop(context);
          } else {
            context.read<ServiceToggleCubit>().goBack();
          }
        }
      },

      child: Scaffold(
        backgroundColor:
            AppColors.background, // يمكنك تغيير لون الخلفية حسب ثيم التطبيق

        body: Stack(
          children: [
            PositionedDirectional(
              top: -70,
              end: -80,
              child: Transform.flip(
                flipX: isRtl,
                child: SvgPicture.asset("assets/ficons/back.svg", width: 250),
              ),
            ),
            Bodywidget(),
          ],
        ),
      ),
    );
  }
}

class Bodywidget extends StatelessWidget {
  const Bodywidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return BlocBuilder<ServiceToggleCubit, BankService>(
      builder: (context, state) {
        List list = state.children;
        Color myContainerColor = AppColors.white;
        if (state.parint != null) {
          if (state.parint!.ishome) {
            myContainerColor = AppColors.sand;
          } else {
            myContainerColor = AppColors.grey;
          }
        }

        return Column(
          children: [
            SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                spacing: 10,
                children: [
                  SizedBox(
                    width: 50,
                    height: 27,
                    child: InkWell(
                      onTap: () {
                        if (state.parint != null) {
                          if (state.parint!.ishome) {
                            context.read<ServiceToggleCubit>().goBack();
                            print('back to home');
                            Navigator.pop(context);
                            // print('backbackbackback');
                          } else {
                            context.read<ServiceToggleCubit>().goBack();
                            print('back');
                            // Navigator.pop(context);
                          }
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: myContainerColor,
                          borderRadius: BorderRadiusDirectional.horizontal(
                            end: Radius.circular(50),
                          ),
                          border: BorderDirectional(
                            bottom: BorderSide(
                              width: AppSizes.lineW2,
                              color: AppColors.white,
                            ),
                            top: BorderSide(
                              width: AppSizes.lineW2,
                              color: AppColors.white,
                            ),
                            end: BorderSide(
                              width: AppSizes.lineW2,
                              color: AppColors.white,
                            ),
                          ),
                        ),

                        child: Transform.translate(
                          offset: Offset(isRtl ? -8 : 8, -8.5),
                          child: Icon(
                            opticalSize: 0.1,
                            fill: 0,
                            Symbols.keyboard_arrow_left,
                            size: 40,
                            grade: 60,
                            color: AppColors.white,
                            weight: 300,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    // mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSizes.gapH16,
                      Text(
                        state.subtitle,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: AppFontSize.s20,
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                      Text(
                        state.title,
                        style: TextStyle(
                          color: AppColors.primaryTextColor,
                          fontSize: AppFontSize.s14,
                          fontWeight: AppFontWeight.regular,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    child: SvgPicture.asset(
                      state.iconPath,
                      height: AppSizes.iconLarge,
                    ),
                  ),
                  Transform.flip(
                    flipX: Directionality.of(context) == TextDirection.ltr,
                    child: Transform.translate(
                      offset: Offset(10, -35),
                      child: SvgPicture.asset(
                        "assets/ficons/Vector-4.svg",

                        width: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  spacing: 18,
                  children: [
                    for (var i in list) Service(bankservice: i),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class Service extends StatelessWidget {
  const Service({super.key, required this.bankservice});
  final BankService bankservice;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(10),
              focusColor: const Color.fromARGB(0, 255, 255, 255),
              highlightColor: const Color.fromARGB(0, 255, 255, 255),

              onTap: () {
                if (bankservice.children.length > 0 &&
                    bankservice.servicesCatalog != 555) {
                  context.read<ServiceToggleCubit>().setServiceState(
                    bankservice,
                  );
                }
              },

              child: Container(
                // margin: EdgeInsets.symmetric(horizontal: 17),
                // height: 100,
                decoration: BoxDecoration(
                  boxShadow: [
                    AppColors.customShadow(context), // استدعاء الدالة هنا
                  ],
                  // boxShadow: [AppColors.shadow],
                  color: AppColors.background2,
                  // F3F2F8
                  borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(0),
                  child: Row(
                    children: [
                      Container(
                        // margin: EdgeInsetsDirectional.only(end: 18),
                        width: 50,
                        height: 60,
                        decoration: BoxDecoration(
                          // color: bankservice.iconColor.withValues(alpha: 0.07),
                          // borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSizes.p8),
                          child: SvgPicture.asset(
                            bankservice.iconPath,
                            // width: 30,
                            // height: 50,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurStyle: BlurStyle.normal,
                                color: Colors.black.withValues(
                                  alpha: 0.2,
                                ), // لون الظل ودرجة الشفافية
                                blurRadius: 15, // درجة التمويه
                                spreadRadius:
                                    -5, // السطر الأهم: تقليص الظل من جميع الجهات لمنع التسرب
                                offset: Offset(isRtl ? 10 : -10, 0),
                                // offset: const Offset(
                                //   10,
                                //   0,
                                // ), // دفع الظل لجهة اليمين فقط
                              ),
                            ],
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                bankservice.title,
                                textAlign: TextAlign.center,
                                // softWrap: true,
                                // overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: AppFontSize.s16,
                                  fontWeight: AppFontWeight.bold,
                                  color: AppColors.primaryTextColor,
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
            ),

            Transform.translate(
              offset: Offset(
                Directionality.of(context) == TextDirection.rtl ? -25.0 : 25.0,
                0,
              ),
              child: Container(
                // height: 30,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 50),
                // color: Colors.amber,
                child: Column(
                  children: [
                    // SizedBox(height: 10),
                    if (bankservice.servicesCatalog == 555)
                      for (var i in bankservice.children)
                        InkWell(
                          onTap: () {
                            print(i.title);
                          },
                          child: Container(
                            width: double.infinity,
                            // height: 30,
                            margin: EdgeInsets.only(bottom: 4),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 204, 204, 204),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text(
                                i.title,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: AppFontSize.s16,
                                  fontWeight: AppFontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),

                    // Text("data"),
                    // Text("data"),
                    // Text("data"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
