import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testflutter/features/home/presentation/cubit/widget_bulder_cubit.dart';
import 'package:testflutter/features/home/presentation/widgets/home_header.dart';
import 'package:testflutter/features/home/presentation/widgets/service_list_stayle_one.dart';
import 'package:testflutter/features/home/presentation/widgets/service_style_manager.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/bank_services_data.dart';
import '../widgets/navbar.dart';
import '../widgets/appbar.dart';
import '../widgets/balance_card.dart';
import 'package:testflutter/l10n/app_localizations.dart';

import '../cubit/banking_services_state.dart';
import '../cubit/service_toggle_cubit.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       localizationsDelegates: AppLocalizations.localizationsDelegates,
//       supportedLocales: AppLocalizations.supportedLocales,
//       theme: ThemeData(
//         // primaryColor: Colors.amber,
//         // colorScheme: ColorScheme.fromSeed(
//         //   seedColor: const Color.fromARGB(255, 251, 248, 248),
//         //   brightness: Brightness.light,
//         // ),
//       ),
//       home: Padding(padding: EdgeInsets.all(0.0), child: MyApp()),
//       debugShowCheckedModeBanner: false,
//     ),
//   );
// }

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) {
        // 1. جلب الترجمة من الـ context

        // 2. توليد شجرة الخدمات باللغة الحالية
        final initialHome = BankServicesData.getServices(l10n, 0);

        // 3. إنشاء الـ Cubit وتمرير البيانات له
        return ServiceToggleCubit(initialHome);
      },
      child: Builder(
        builder: (newContext) {
          return Scaffold(
            // extendBodyBehindAppBar: true,
            backgroundColor: AppColors.background,
            appBar: buildAppBar(newContext),
            body: MyWidget(),
            // bottomNavigationBar: NavBar(),
          );
        },
      ),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // final isToggled = ref.watch(toggleProvider);
    return SizedBox(
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ToggleCubit()),
          BlocProvider(create: (context) => DialogBuilder()),
        ],
        child: Stack(
          children: [
            Positioned(
              bottom: -70,
              left: -190,
              // height: 12,
              child: SvgPicture.asset(
                "assets/ficons/backBottom.svg",
                width: 500,
                // width: MediaQuery.sizeOf(context).width,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),

              child: Column(
                children: [
                  HomeHeader(),
                  SizedBox(height: 10),
                  AccountsCardList(),

                  // ServiceListStyleOne(),
                  ServiceStyleManager(),
                  // ServiceListStyleOne(),
                  // isToggled ? const ServiceListStyleOne() : const ServiceListStyleTwo(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
