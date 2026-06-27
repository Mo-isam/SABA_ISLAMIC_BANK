import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:flutter/widget_previews.dart';
import 'package:testflutter/core/theme/app_colors.dart';
import 'package:testflutter/features/home/presentation/cubit/widget_bulder_cubit.dart';
import 'package:testflutter/features/home/presentation/widgets/banking%20services%20widgets/sub_title.dart';
import 'package:testflutter/features/home/presentation/widgets/banking%20services%20widgets/testt.dart';
import 'package:testflutter/features/home/presentation/widgets/banking%20services%20widgets/text_filed.dart';
import 'package:testflutter/features/home/presentation/widgets/banking%20services%20widgets/title.dart';
import '../../../../../core/utils/dialog_helper.dart';
import '../../cubit/service_toggle_cubit.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color.fromARGB(255, 255, 255, 255),
      ),
      home: MyWidget(),
    ),
  );
}

class MyWidget extends StatelessWidget {
  @Preview(name: "Transfer Through Account")
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: InkWell(
        onTap: () {
          //  context.read<ServiceToggleCubit>().setServiceState(
          //   bankservice.servicesCatalog,
          // );
        },
        child: Center(
          child: Column(
            spacing: 10,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(color: Colors.amber),
                child: Center(
                  child: IconButton(
                    onPressed: () {
                      // DialogHelper.createSingleButtonDialog(context, Text("data"));
                      DialogHelper.createTwoButtonDialog(
                        context,
                        Testt(dialogEntities: []),
                        "OK",
                        "cancel",
                      );
                    },
                    icon: Icon(Symbols.abc),
                  ),
                ),
              ),

              Title0(title: "TRANSFER"),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Transfer To  Account",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.primaryTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                height: 2,
                width: double.infinity,
                color: const Color.fromARGB(255, 255, 0, 0),
              ),
              // Textfiled1(hint: "Amount"),
              // Textfiled1(hint: "From account"),
              // Textfiled1(hint: "Account NO."),
            ],
          ),
        ),
      ),
    );
  }
}
