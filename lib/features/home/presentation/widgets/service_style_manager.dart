import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/features/home/domain/entities/bank_service.dart';
import 'package:testflutter/features/home/presentation/cubit/banking_services_state.dart';
import 'package:testflutter/features/home/presentation/widgets/service_list_stayle_one.dart';
import 'package:testflutter/features/home/presentation/widgets/service_list_stayle_two.dart';
import '../cubit/service_toggle_cubit.dart';

class ServiceStyleManager2 extends StatelessWidget {
  const ServiceStyleManager2({super.key, required this.x});
  final List x;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToggleCubit, bool>(
      builder: (context, state4) {
        return state4
            ? ServiceListStyleOne()
            : ServiceListStyleTwo(bankServiceList: x);
      },
    );
  }
}

class ServiceStyleManager extends StatelessWidget {
  const ServiceStyleManager({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ServiceToggleCubit, BankService>(
      builder: (context, state) {
        return ServiceStyleManager2(x: state.children);
      },
    );
  }
}
