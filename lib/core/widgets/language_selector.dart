import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/Cubit/language_cubit.dart';
import '../../../../core/theme/app_colors.dart';

class LanguageSelectorState extends StatefulWidget {
  const LanguageSelectorState({super.key});

  @override
  State<LanguageSelectorState> createState() => _LanguageSelectorStateState();
}

class _LanguageSelectorStateState extends State<LanguageSelectorState> {
  String? selectedLanguage;
  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      width: 242,
      hintText: "Choose Language",
      alignmentOffset: Offset(0, 4),

      trailingIcon: const Icon(Icons.keyboard_arrow_down),
      selectedTrailingIcon: const Icon(Icons.keyboard_arrow_up),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.gryList,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),

      menuStyle: MenuStyle(
        maximumSize: WidgetStateProperty.all(Size.fromWidth(242)),

        // fixedSize: const WidgetStatePropertyAll(),
        backgroundColor: WidgetStateProperty.all(
          AppColors.gryList,
        ), // جرب نفس اللون للتبسيط
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),

      dropdownMenuEntries: const [
        DropdownMenuEntry<String>(value: 'ar', label: "Arabic"),
        DropdownMenuEntry<String>(value: 'en', label: "English"),
      ],

      onSelected: (String? value) {
        if (value != null) {
          
          print("Value selected: $value");
          context.read<LanguageCubit>().changeLanguage(
            value,
          ); // تحقق من الـ Debug Console
        }
      },
    );
  }
}
