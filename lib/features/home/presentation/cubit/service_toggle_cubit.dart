import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/features/home/data/models/bank_services_data.dart';
import 'package:testflutter/features/home/domain/entities/bank_service.dart';

class ServiceToggleCubit extends Cubit<BankService> {
  ServiceToggleCubit(super.initialHome);
  // bool _home = true;

  void setServiceState(BankService servicelist) {
    emit(servicelist);
  }
  // void setServiceState(int serviceStateIndex) {
  //   switch (serviceStateIndex) {
  //     case 0:
  //       emit(homeServiceList);
  //       _home = true;
  //       break;
  //     case 01:
  //       emit(bankServiceList);
  //       _home = false;
  //       break;
  //     case 02:
  //       emit(sabaExpressList);
  //       _home = false;
  //       break;
  //     case 03:
  //       emit(foreignTransfer);
  //       _home = false;
  //       break;
  //     case 04:
  //       emit(sabaPay);
  //       _home = false;
  //       break;
  //     case 05:
  //       emit(paymentsServices);
  //       _home = false;
  //       break;
  //     case 06:
  //       emit(bankingService);
  //       _home = false;
  //       break;

  //     default:
  //       // emit(homeServiceList);

  //       _home = false;
  //   }
  // }

  bool ishome() {
    // state.ishome
    return state.ishome;
  }

  void goBack() {
    if (state.parint != null) {
      emit(state.parint!);
    }
  }
}
