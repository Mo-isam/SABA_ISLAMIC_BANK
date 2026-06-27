import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testflutter/core/theme/app_sizes.dart';
import '../theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final SvgPicture svgicon;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.svgicon,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 50,
      width: 260,
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          suffixIconConstraints: const BoxConstraints(
            maxWidth: 46,
            minHeight: 50,
            maxHeight: 50,
          ),
          suffixIcon: Container(
            // margin: const EdgeInsetsDirectional.only(end: 16),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              // color: AppColors.lightGreen,
              borderRadius: BorderRadiusDirectional.horizontal(
                start: Radius.circular(10),
              ),
            ),
            child: svgicon,
          ),
          hintText: hintText,
          hintStyle: TextStyle(color: AppColors.primary),
          filled: true,
          fillColor: AppColors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.sand,
              width: AppSizes.lineW2,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.sand,
              width: AppSizes.lineW2,
            ),
          ),
        ),
      ),
    );
  }
}
