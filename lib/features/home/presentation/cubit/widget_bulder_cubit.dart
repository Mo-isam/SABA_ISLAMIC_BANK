import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testflutter/features/home/domain/entities/dilog_class.dart';
import '../../data/models/dilog_data.dart';

class DialogBuilder extends Cubit<List> {
  DialogBuilder() : super([]);

  void updateDialogEntities(List serviceStateIndex) {
    emit(serviceStateIndex);
  }

  List stateReada() {
    return state;
  }
}
