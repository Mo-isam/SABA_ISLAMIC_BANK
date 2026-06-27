import 'package:flutter/material.dart';
import 'package:testflutter/core/theme/app_colors.dart';

class Title0 extends StatelessWidget {
  const Title0({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: AppColors.secondaryTextColor,
        fontSize: 20,
        letterSpacing: 0.4,

        fontWeight: FontWeight.w500,
      ),
    );
  }
}
