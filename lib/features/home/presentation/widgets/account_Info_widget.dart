import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';

class AccountInfoWidget extends StatelessWidget {
  const AccountInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Color primaryColor = AppColors.primary;
    double accountBorderSize = AppSizes.lineW3;

    String bankAccountNumber = '00000000000';
    String accountType = "جـــــــــــــــــــــــــــــاري";
    String balanceInAccount = "الرصيـــــــد المتـــــــــاح";
    String balance = "YER ***********";
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Stack(
        children: [
          Container(
            // width: 200,
            // height: 200,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSizes.p12,
              vertical: 0,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(width: accountBorderSize, color: primaryColor),
            ),
            child: Stack(
              children: [
                Align(
                  alignment: AlignmentGeometry.topCenter,
                  child: SizedBox(
                    // color: Colors.amber,
                    child: SvgPicture.asset(
                      "assets/ficons/Group_80.svg",
                      height: AppSizes.iconMedium,
                    ),
                  ),
                ),
                Positioned(
                  top: 55,
                  left: 0,
                  child: SizedBox(
                    child: SvgPicture.asset(
                      "assets/ficons/arrow.svg",
                      height: AppSizes.iconSmall,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 16,
                  right: 0,
                  // alignment: AlignmentGeometry.bottomStart,
                  child: SizedBox(
                    child: SvgPicture.asset(
                      "assets/ficons/qr.svg",
                      width: AppSizes.iconMedium - 8,
                    ),
                  ),
                ),
                Center(
                  child: SizedBox(
                    // color: Colors.amber,
                    width: 130,
                    child: Column(
                      // spacing: 6,
                      mainAxisSize: MainAxisSize.min,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppSizes.gapH16,
                        SizedBox(
                          // color: Colors.amber,
                          height: 100,
                          child: Column(
                            // spacing: 10,
                            mainAxisSize: MainAxisSize.max,
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                // height: 20,
                                child: Padding(
                                  padding: EdgeInsetsGeometry.symmetric(
                                    horizontal: 10,
                                  ),
                                  child: Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          "assets/ficons/accont.svg",
                                          height: AppSizes.iconSmall,
                                        ),
                                        Text(
                                          bankAccountNumber,
                                          textDirection: TextDirection.ltr,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "$accountType\n$balanceInAccount",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.primaryTextColor,
                                  fontWeight: AppFontWeight.bold,
                                  fontSize: AppFontSize.s14,
                                ),
                              ),
                              SizedBox(height: 10),

                              Container(
                                // height: 200,
                                // width: 100,
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSizes.p8,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(width: AppSizes.lineW1),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  // mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      child: SvgPicture.asset(
                                        "assets/ficons/bank.svg",
                                        height: AppSizes.iconSmall - 5,
                                      ),
                                    ),
                                    // Spacer(),
                                    // AppSizes.gapW4,
                                    SizedBox(
                                      child: Text(
                                        balance,
                                        textDirection: TextDirection.ltr,
                                        style: TextStyle(
                                          color: AppColors.primaryTextColor,
                                          fontSize: AppFontSize.s10,
                                          fontWeight: AppFontWeight.semiBold,
                                        ),
                                      ),
                                    ),

                                    // AppSizes.gapW4,
                                    SizedBox(
                                      child: InkWell(
                                        onTap: () {
                                          print("accont");
                                        },
                                        child: SvgPicture.asset(
                                          "assets/ficons/hide.svg",
                                          height: AppSizes.iconSmall - 6,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSizes.gapH4,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: -20,
            right: -20,
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border.all(
                  width: accountBorderSize,
                  color: primaryColor,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          Positioned(
            top: -20,
            left: -20,
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border.all(
                  width: accountBorderSize,
                  color: primaryColor,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            right: -20,
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border.all(
                  width: accountBorderSize,
                  color: primaryColor,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            left: -20,
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                border: Border.all(
                  width: accountBorderSize,
                  color: primaryColor,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
