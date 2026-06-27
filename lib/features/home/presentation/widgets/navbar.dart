import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/features/home/presentation/cubit/service_toggle_cubit.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              // iconSize: 20,
              onPressed: () {},
              icon: SvgPicture.asset(
                "assets/ficons/Side_Bar_Menue_1.svg",
                width: 30,
                height: 22,
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  icon: SvgPicture.asset(
                    "assets/ficons/Home_1.svg",
                    width: 16.7,
                    height: 18.34,
                    colorFilter: ColorFilter.mode(
                      AppColors.lightGreen,
                      BlendMode.srcIn,
                    ),
                  ),
                  onPressed: () {
                    context.read<ServiceToggleCubit>().goBack();
                  },
                  // icon: Icon(Appicons.home_1, color: AppColors.lightGreen),
                ),

                // SizedBox(height: 11.2),
                Container(
                  width: 35,
                  height: 2.5,

                  decoration: BoxDecoration(
                    color: AppColors.lightGreen,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                "assets/ficons/QR_COde_1.svg",
                colorFilter: ColorFilter.mode(
                  AppColors.primaryTextColor,
                  BlendMode.srcIn,
                ),
                width: 28.09,
                height: 28.09,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
