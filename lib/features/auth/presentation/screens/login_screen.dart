import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';
import 'package:testflutter/features/auth/presentation/screens/bottom_navigation_bar.dart';
import 'package:testflutter/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/dialog_helper.dart';
import '../../../../core/widgets/language_selector.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../home/presentation/pages/home.dart';
// import 'lib/features/home/presentation/pages/home.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // extendBodyBehindAppBar: true,
      extendBodyBehindAppBar: true,
      appBar: loginAppBar(context),

      bottomNavigationBar: CustomBottomNavBar(l10n: l10n),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.background,
          // gradient: LinearGradient(
          //   colors: [AppColors.primaryTeal, AppColors.lightGreen],
          //   transform: GradientRotation(65 * math.pi / 180),
          // ),
        ),
        child: SafeArea(
          // top: fals,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          // Spacer(flex: 1),
                          // const _LogoWidget(), // مكون مفصول
                          // const Spacer(flex: 2),
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSizes.p12,
                            ),
                            child: SizedBox(
                              child: Text(
                                l10n.welcomeMessage,
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontSize: AppFontSize.s24 + 4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),

                          const Spacer(flex: 3),
                          const _LoginFormWidget(), // مكون مفصول
                          const Spacer(flex: 3),
                          const _FingerprintWidget(),
                          const SizedBox(height: 5),
                          // Spacer(),
                          // Placeholder(), // مكون مفصول
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  AppBar loginAppBar(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0.0,
      clipBehavior: Clip.none,
      toolbarHeight: 170,
      backgroundColor: const Color.fromARGB(0, 255, 63, 63),
      elevation: 0,
      centerTitle: true,
      titleSpacing: 0,

      title: Container(
        // color: Colors.amberAccent,
        child: Stack(
          children: [
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: AppSizes.p32,
                vertical: AppFontSize.s24,
              ),
              // width: double.infinity,
              // color: Colors.amber,
              child: const _LogoWidget(),
            ),
            Align(
              alignment: AlignmentGeometry.topRight,
              child: Container(
                margin: EdgeInsets.symmetric(
                  horizontal: AppSizes.p4,
                  vertical: AppSizes.p24,
                ),

                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: SvgPicture.asset(
                    "assets/ficons/logo2.svg",
                    width: 112,
                  ),
                ),
              ),
            ),
            Positioned(
              top: -40,
              left: -40,
              child: Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(
                    color: AppColors.primary,
                    width: AppSizes.lineW2,
                  ),
                  borderRadius: BorderRadius.circular(50),
                ),
                margin: EdgeInsets.only(left: 0),
                child: Align(
                  alignment: Alignment(0.7, 0.7),
                  child: IconButton(
                    constraints: const BoxConstraints(),

                    icon: SvgPicture.asset(
                      "assets/ficons/Vector-3.svg",
                      width: 30,
                    ),
                    onPressed: () {
                      DialogHelper.createSingleButtonDialog(
                        context,
                        LanguageSelectorState(),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomIconWidget extends StatelessWidget {
  const CustomIconWidget({super.key, required this.icon});
  final SvgPicture icon;
  @override
  Widget build(BuildContext context) {
    // var icons = Icons.abc;
    return GestureDetector(
      onTap: () {
        //اضف الفعل المطلوب هنا
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.sand,
          border: Border.all(width: AppSizes.lineW4, color: AppColors.white),
          borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        ),
        child: icon,
      ),
    );
  }
}

class _LogoWidget extends StatelessWidget {
  const _LogoWidget();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        // mainAxisSize: MainAxisSize.max,
        children: [
          SvgPicture.asset(
            "assets/ficons/logo.svg",
            width: 100,
            // colorFilter: ColorFilter.mode(AppColors.sand, BlendMode.srcIn),
          ),
          // Text(
          //   l10n.appName,
          //   style: TextStyle(
          //     color: AppColors.seaGreen,
          //     fontSize: 20,
          //     fontWeight: FontWeight.bold,
          //     fontFamily: "Roboto",
          //   ),
          // ),
          Container(
            height: 2,
            margin: EdgeInsets.only(top: 10),
            // width: 300,
            decoration: BoxDecoration(color: AppColors.sand),
          ),
          const SizedBox(height: 23),
          // Spacer(),
        ],
      ),
    );
  }
}

class _LoginFormWidget extends StatelessWidget {
  const _LoginFormWidget();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      // width: 315,
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // const SizedBox(height: 21),
          CustomTextField(
            hintText: l10n.usernamePlaceholder,
            svgicon: SvgPicture.asset(
              "assets/ficons/Vector-1.svg",
              width: AppSizes.iconMedium,
            ),
          ),
          const SizedBox(height: 10),
          CustomTextField(
            hintText: l10n.passwordPlaceholder,

            svgicon: SvgPicture.asset(
              "assets/ficons/Vector.svg",
              height: AppSizes.iconSmall + 2,
            ),
            isPassword: true,
          ),
          const SizedBox(height: 10),
          // الزر يمكن تحويله لـ CustomButton في مجلد core أيضاً!
          CustomButton(
            text: l10n.loginButton,
            onPressed: () {
              print("open");
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Home()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FingerprintWidget extends StatefulWidget {
  const _FingerprintWidget();

  @override
  State<_FingerprintWidget> createState() => _FingerprintWidgetState();
}

class _FingerprintWidgetState extends State<_FingerprintWidget> {
  bool isRememberMe = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      // color: Colors.amber,
      height: 150,
      child: Stack(
        children: [
          Positioned(
            bottom: 30,
            right: -2,
            // alignment: AlignmentGeometry.bottomRight,
            child: Container(
              width: 110,
              // height: 20, // الارتفاع محكوم تماماً الآن
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.p8,
                vertical: AppSizes.p4,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Directionality(
                textDirection: TextDirection.rtl, // النص يمين والمربع يسار
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // توسيط عمودي مثالي
                  children: [
                    // 1. النص
                    Expanded(
                      child: Text(
                        l10n.offlineLogin,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: AppFontSize.s12,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    // 2. المربع الصغير المعزول عن أي مسافات خارجية
                    SizedBox(
                      width: 20,
                      height: 20, // حجم الصندوق محدد بالمليمتر
                      child: Checkbox(
                        value: isRememberMe,
                        materialTapTargetSize: MaterialTapTargetSize
                            .shrinkWrap, // إلغاء مساحة النقر الخارجية الزائدة
                        visualDensity:
                            VisualDensity.compact, // ضغط المربع لأصغر حجم
                        checkColor: AppColors.primary,
                        fillColor: WidgetStateProperty.resolveWith<Color>((
                          states,
                        ) {
                          if (states.contains(WidgetState.selected)) {
                            return AppColors.white;
                          }
                          return const Color.fromARGB(255, 255, 255, 255);
                        }),
                        side: const BorderSide(
                          color: AppColors.white,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (bool? value) {
                          print("Check");
                          setState(() {
                            isRememberMe = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment(-0.35, -0.8),
            child: SvgPicture.asset("assets/ficons/Vector-4.svg", width: 30),
          ),
          Align(
            alignment: AlignmentGeometry.center,
            child: SvgPicture.asset("assets/ficons/Vector-2.svg", width: 50),
          ),
          // const SizedBox(height: 10),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Text(
              l10n.fingerprintLogin,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: AppFontSize.s24,
                fontWeight: AppFontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
