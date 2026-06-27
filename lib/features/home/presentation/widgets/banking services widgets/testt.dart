import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:testflutter/features/home/presentation/cubit/widget_bulder_cubit.dart';
import '../../../domain/entities/dilog_class.dart';
import 'Controllers.dart';
import 'sub_title.dart';
import 'text_filed.dart';
import 'title.dart';

class Testt extends StatelessWidget {
  const Testt({super.key, required this.dialogEntities});
  final List dialogEntities;
  @override
  Widget build(BuildContext context) {
    final controller = context.read<DialogControllers>();

    return SizedBox(
      width: double.maxFinite,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 10,
        children: [
          for (var entity in dialogEntities)
            switch (entity.type) {
              'title' => Title0(title: entity.text),
              'subtitle' => SubTitle(sutitle: entity.text),
              'textField' => CustomInputField(
                hint: entity.text,
                controllers: controller.addNewController(),
              ),
              _ => SizedBox.shrink(),
            },
        ],
      ),
    );
  }
}

class ServiceStyleManager0 extends StatelessWidget {
  const ServiceStyleManager0({super.key});

  @override
  Widget build(BuildContext context) {
    final dialogEntities = context.read<DialogBuilder>().stateReada();
    return Testt(dialogEntities: dialogEntities);
  }
}
