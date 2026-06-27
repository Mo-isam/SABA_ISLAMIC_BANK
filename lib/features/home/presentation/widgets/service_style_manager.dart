import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/features/home/domain/entities/bank_service.dart';
import 'package:testflutter/features/home/presentation/widgets/service_list_stayle_two.dart';
import '../cubit/service_toggle_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceStyleManager extends StatefulWidget {
  const ServiceStyleManager({super.key});

  @override
  State<ServiceStyleManager> createState() => _ServiceStyleManagerState();
}

class _ServiceStyleManagerState extends State<ServiceStyleManager> {
  List x = [];
  bool y = true;

  @override
  void initState() {
    super.initState();

    // 1. فحص الحالة فور فتح الشاشة (لحل مشكلة عدم الظهور في المرة الأولى)
    final currentState = context.read<ServiceToggleCubit>().state;
    if (currentState.ishome && y) {
      x = currentState.children;
      y = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServiceToggleCubit, BankService>(
      // 2. سيعمل هذا الـ listener فقط إذا تغيرت الحالة لاحقاً وكان y لا يزال true
      listenWhen: (previous, current) => current.ishome && y,

      listener: (context, state) {
        setState(() {
          x = state.children;
          y = false;
        });
      },

      builder: (context, state) {
        // 3. عرض الواجهة بالبيانات الصحيحة من أول لحظة
        return ServiceListStyleTwo(bankServiceList: x);
      },
    );
  }
}
