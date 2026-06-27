import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'dart:ui';
import '../../../../core/theme/app_colors.dart';
import '../../features/home/presentation/widgets/banking services widgets/Controllers.dart';
import 'package:provider/provider.dart';

class DialogHelper {
  // دالة لرسائل الخطأ
  static void createSingleButtonDialog(
    BuildContext context,
    Widget dialogContent,
  ) {
    showDialog(
      context: context,
      barrierColor: AppColors.backgroundBlur,
      barrierDismissible: false,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 5, // قوة الـ blur
            sigmaY: 5,
          ),

          child: AlertDialog(
            elevation: 5,
            shadowColor: Color.fromRGBO(226, 232, 237, 1),
            titlePadding: EdgeInsets.only(left: 36, right: 36, top: 46),
            contentPadding: EdgeInsets.only(
              left: 36,
              right: 36,
              top: 46,
              bottom: 13,
            ),
            actionsPadding: EdgeInsets.only(left: 36, right: 36, bottom: 46),

            // title: Text("Counter"),
            content: dialogContent,
            // content: _DropdownMenu0State(),
            // content: ChoseLanguage(),
            alignment: Alignment.center,

            backgroundColor: Colors.white,

            // actionsAlignment: Alignment.centerLeft,
            actions: [
              SizedBox(
                width: 242,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // يقفل الـ dialog
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.turquoiseGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "OK",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void createTwoButtonDialog(
    BuildContext context,
    Widget dialogContent,
    String confirmButtonText,
    String cancelButtonText,
  ) {
    showDialog(
      useSafeArea: true,
      // fullscreenDialog: true,
      context: context,
      barrierColor: AppColors.backgroundBlur,
      barrierDismissible: false,
      builder: (context) {
        return Provider<DialogControllers>(
          create: (_) => DialogControllers(),
          dispose: (_, controllers) => controllers.dispose(),
          child: Builder(
            builder: (dialogContext) {
              return BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 5, // قوة الـ blur
                  sigmaY: 5,
                ),

                child: AlertDialog(
                  insetPadding: EdgeInsets.all(30),
                  constraints: BoxConstraints(maxWidth: 315),
                  elevation: 5,
                  shadowColor: Color.fromRGBO(226, 232, 237, 1),
                  titlePadding: EdgeInsets.only(left: 36, right: 36, top: 46),
                  contentPadding: EdgeInsets.only(
                    left: 36,
                    right: 36,
                    top: 46,
                    bottom: 13,
                  ),
                  actionsPadding: EdgeInsets.only(
                    left: 36,
                    right: 36,
                    bottom: 46,
                  ),

                  // title: Text("Counter"),
                  content: dialogContent,

                  // content: _DropdownMenu0State(),
                  // content: ChoseLanguage(),
                  alignment: Alignment.center,
                  actionsOverflowButtonSpacing: 0,
                  actionsAlignment: MainAxisAlignment.spaceBetween,

                  backgroundColor: Colors.white,

                  // actionsAlignment: Alignment.centerLeft,
                  actions: [
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                final ctrls = dialogContext
                                    .read<DialogControllers>();
                                ctrls.display();
                                // print("البيانات المستخرجة:");
                                // print("الاسم: ${ctrls.nameController.text}");
                                // print("الإيميل: ${ctrls.emailController.text}");

                                Navigator.pop(context); // يقفل الـ dialog
                              },

                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: AppColors.turquoiseGreen,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.horizontal(
                                    start: Radius.circular(10),
                                  ),
                                ),
                              ),
                              child: Text(
                                confirmButtonText,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context); // يقفل الـ dialog
                              },

                              style: ElevatedButton.styleFrom(
                                elevation: 0,

                                // backgroundColor: AppColors.gry,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.horizontal(
                                    end: Radius.circular(10),
                                  ),
                                ),
                              ),
                              child: Text(
                                cancelButtonText,
                                style: TextStyle(
                                  color: AppColors.primaryTextColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    //
                    //
                  ],
                ),
              );
            },
          ),
        );
      },
    );

    // ... نفس الفكرة بتصميم مختلف
  }
}
