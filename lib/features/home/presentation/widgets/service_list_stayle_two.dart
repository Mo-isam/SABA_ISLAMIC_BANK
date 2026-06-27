import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/core/theme/app_font_size.dart';
import 'package:testflutter/core/theme/app_sizes.dart';
import 'package:testflutter/features/home/presentation/cubit/service_toggle_cubit.dart';

import '../../domain/entities/bank_service.dart';

import './service_list_stayle_one.dart';

class ServiceListStyleTwo extends StatelessWidget {
  const ServiceListStyleTwo({super.key, required this.bankServiceList});
  final List bankServiceList;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        child: GridView.count(
          crossAxisCount: 3,
          clipBehavior: Clip.none,
          addAutomaticKeepAlives: false,
          mainAxisExtent: 85,
          mainAxisSpacing: 0,

          shrinkWrap: true,
          children: [
            // if(bankServiceList.)
            for (int i = 0; i < bankServiceList.length - 1; i++)
              Container(
                decoration: BoxDecoration(
                  border: i >= bankServiceList.length - 4
                      ? null
                      : const Border(
                          bottom: BorderSide(
                            color: AppColors.primaryTextColor,
                            width: AppSizes.lineW1,
                          ),
                        ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 7.5),
                child: Service(bankservice: bankServiceList[i]),
              ),
          ],
        ),
      ),
    );
  }
}

class Service extends StatelessWidget {
  const Service({super.key, required this.bankservice});
  final BankService bankservice;

  @override
  Widget build(BuildContext context) {
    final List<String> subtitleWords = bankservice.subtitle.split(" ");
    String firstWordFromSubtitle = "";
    if (subtitleWords.isNotEmpty) {
      firstWordFromSubtitle = subtitleWords[0];

      if (subtitleWords.length > 1) {
        String secondWordFromSubtitle = subtitleWords[1];
        firstWordFromSubtitle =
            "$firstWordFromSubtitle $secondWordFromSubtitle";
      }
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),

        onTap: () {
          if (context.read<ServiceToggleCubit>().ishome()) {
            context.read<ServiceToggleCubit>().setServiceState(bankservice);

            final myServiceCubit = context.read<ServiceToggleCubit>();

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BlocProvider.value(
                  // 2. تمرير النسخة الملتقطة إلى الصفحة الجديدة
                  value: myServiceCubit,
                  child: ServiceListStyleOne(
                    // أو يمكنك الاستغناء عن هذا المتغير كلياً بما أنك تستخدم BlocBuilder بالداخل
                  ),
                ),
              ),
            );
            print("test123${bankservice.servicesCatalog}");
          }
          // else {
          //   final localizedList = DialogData.getServices(
          //     AppLocalizations.of(context)!,
          //     bankservice.servicesCatalog,
          //   );
          //   print(localizedList);
          //   context.read<DialogBuilder>().updateDialogEntities(localizedList);

          //   final currentDialogBuilder = context.read<DialogBuilder>();

          //   DialogHelper.createTwoButtonDialog(
          //     context,
          //     BlocProvider.value(
          //       value: currentDialogBuilder,
          //       child: ServiceStyleManager0(),
          //     ),
          //     'confirm',
          //     "cancel",
          // );

          // print(context.read<DialogBuilder>().stateReada());
          // }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                // width: 33,
                // height: 33,
                decoration: BoxDecoration(
                  // color: bankservice.iconColor.withValues(alpha: 0.1),
                  // color: AppColors.white,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: SvgPicture.asset(bankservice.iconPath, height: 20),
                ),
              ),
              SizedBox(height: 4),
              Text(
                firstWordFromSubtitle,
                textAlign: TextAlign.center,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: AppFontSize.s14,
                  fontWeight: AppFontWeight.bold,
                  color: AppColors.primaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
