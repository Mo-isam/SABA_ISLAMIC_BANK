import 'package:testflutter/l10n/app_localizations.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/bank_service.dart';
import '../../domain/entities/dilog_class.dart';

//  final l10n = AppLocalizations.of()!;

import 'package:flutter/material.dart';

class DialogData {
  // دالة تستقبل الـ context لتوليد القائمة مترجمة
  static List<DialogEntity> getServices(
    AppLocalizations l10n,
    int serviceStateIndex,
  ) {
    // final l10n = AppLocalizations.of(context)!;
    List dialogDataList = [
      // 0. SOMALIA
      [
        DialogEntity(type: "title", text: l10n.transfer),
        DialogEntity(type: "subtitle", text: l10n.transferThroughAccount),
        DialogEntity(type: "textField", text: l10n.amount),
        DialogEntity(type: "textField", text: l10n.fromAccount),
        DialogEntity(type: "textField", text: l10n.toAccount),
      ],
      // 1. TRANSFER
      [
        DialogEntity(type: "title", text: l10n.transfer),
        DialogEntity(type: "subtitle", text: l10n.transferToAnotherAccount),
        DialogEntity(type: "textField", text: l10n.fromAccount),
        DialogEntity(type: "textField", text: l10n.accountNo),
      ],
      // 2. ACCOUNT STATEMENT
      [
        DialogEntity(type: "title", text: l10n.accountStatement),
        DialogEntity(type: "subtitle", text: l10n.maxBankStatementInterval),
        DialogEntity(type: "textField", text: l10n.accountNo),
        DialogEntity(type: "textField", text: l10n.fromDate),
        DialogEntity(type: "textField", text: l10n.toDate),
      ],
      [
        DialogEntity(type: "title", text: l10n.sendingCash),
        DialogEntity(type: "subtitle", text: l10n.wireToName),
        DialogEntity(type: "textField", text: l10n.amount),
        DialogEntity(type: "textField", text: l10n.accountNo),
        DialogEntity(type: "textField", text: l10n.nameOfBeneficiaryCash),
        DialogEntity(type: "textField", text: l10n.beneficiaryMobile),
      ],
      [
        DialogEntity(type: "title", text: l10n.pay),
        DialogEntity(type: "subtitle", text: l10n.nameOfPoint),
        DialogEntity(type: "textField", text: l10n.amount),
        DialogEntity(type: "textField", text: l10n.chooseAccount),
      ],
      // 3. SOMALIA (نفس القائمة الأولى)
      [
        DialogEntity(type: "title", text: l10n.somalia),
        DialogEntity(type: "subtitle", text: l10n.sendMoneyToSomalia),
        DialogEntity(type: "textField", text: l10n.amount),
        DialogEntity(type: "textField", text: l10n.accountNo),
        DialogEntity(type: "textField", text: l10n.nameOfBeneficiary),
        DialogEntity(type: "textField", text: l10n.beneficiaryMobileNo),
      ],
    ];

    return dialogDataList[serviceStateIndex];
  }
}
