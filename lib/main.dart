import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/Cubit/language_cubit.dart';
import 'package:testflutter/features/auth/presentation/screens/login_screen.dart';
import 'package:testflutter/features/home/presentation/pages/home.dart';
import 'package:testflutter/l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    BlocProvider(create: (context) => LanguageCubit(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, Locale>(
      builder: (context, locale) {
        return MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          // locale: const Locale('ar'), // أو اللغة التي تفضلها
          supportedLocales: AppLocalizations.supportedLocales,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            textTheme: GoogleFonts.cairoTextTheme(Theme.of(context).textTheme),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color.fromARGB(255, 255, 0, 0),
              brightness: Brightness.light,
            ),
          ),
          home: LoginScreen(), // استدعاء الشاشة من ميزة الـ Auth
        );
      },
    );
  }
}
