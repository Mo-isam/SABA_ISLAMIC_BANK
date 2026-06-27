import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';
import 'package:testflutter/features/auth/presentation/screens/login_screen.dart';
import 'package:testflutter/l10n/app_localizations.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(0, 255, 193, 7),
      // height: 200,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(AppSizes.p12),
            color: AppColors.sand,
            child: Stack(
              // mainAxisSize: MainAxisSize.max,

              // mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Align(
                  alignment: AlignmentGeometry.centerEnd,
                  child: SizedBox(
                    child: Text(
                      l10n.createAccount,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: AppFontSize.s12,
                        fontWeight: AppFontWeight.semiBold,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SizedBox(
                      child: Text(
                        l10n.customerService,
                        style: TextStyle(
                          color: AppColors.white,
                          fontWeight: AppFontWeight.semiBold,
                          fontSize: AppFontSize.s12,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.centerStart,
                  child: SizedBox(
                    child: Text(
                      l10n.forgotPassword,

                      style: TextStyle(
                        color: AppColors.white,
                        fontWeight: AppFontWeight.semiBold,
                        fontSize: AppFontSize.s12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // SizedBox(height: 200, child: Placeholder()),
          Container(
            color: AppColors.background,

            padding: EdgeInsets.symmetric(vertical: AppSizes.p12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/ficons/facebook.svg",
                            height: AppSizes.iconMedium,
                          ),
                          SvgPicture.asset(
                            "assets/ficons/x.svg",
                            height: AppSizes.iconMedium,
                          ),
                          SvgPicture.asset(
                            "assets/ficons/insta.svg",
                            height: AppSizes.iconMedium,
                          ),
                          SvgPicture.asset(
                            "assets/ficons/youtube.svg",
                            height: AppSizes.iconMedium,
                          ),
                        ],
                      ),
                      Text(
                        "www.sabaislamibank.com",
                        style: TextStyle(
                          fontSize: AppFontSize.s12,
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            "assets/ficons/info.svg",
                            height: AppSizes.iconMedium,
                          ),
                          SvgPicture.asset(
                            "assets/ficons/wep.svg",
                            height: AppSizes.iconMedium,
                          ),
                        ],
                      ),
                      Text(
                        "sababank.com",
                        style: TextStyle(
                          fontSize: AppFontSize.s12,
                          fontWeight: AppFontWeight.semiBold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
