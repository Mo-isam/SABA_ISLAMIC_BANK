import 'package:flutter/material.dart';
import 'package:testflutter/core/theme/app_colors.dart';

class SubTitle extends StatelessWidget {
  const SubTitle({super.key, required this.sutitle});

  final String sutitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: BorderDirectional(
          bottom: BorderSide(width: 1, color: AppColors.justALine),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8.50),
        child: Align(
          alignment: AlignmentGeometry.centerStart,
          child: Text(
            sutitle,
            // textDirection: TextDirection./,
            style: TextStyle(
              fontSize: 14,
              letterSpacing: -0.14,
              color: AppColors.primaryTextColor.withValues(alpha: 0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
