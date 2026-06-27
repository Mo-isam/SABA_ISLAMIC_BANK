import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/core/theme/app_colors.dart';

import 'Controllers.dart';

class CustomInputField extends StatelessWidget {
  const CustomInputField({
    super.key,
    required this.hint,
    required this.controllers,
  });
  final String hint;
  final TextEditingController controllers;
  @override
  Widget build(BuildContext context) {
    // final controller = context.read<DialogControllers>().addNewController();
    return TextField(
      controller: controllers,

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),

        // disabledBorder: OutlineInputBorder(
        //   borderRadius: BorderRadius.circular(10),
        // ),
        filled: true,
        hintText: hint,
        hintStyle: TextStyle(
          color: AppColors.primaryTextColor.withValues(alpha: 0.5),
          fontSize: 13,
        ),
        fillColor: AppColors.gryList,
      ),
    );
  }
}
