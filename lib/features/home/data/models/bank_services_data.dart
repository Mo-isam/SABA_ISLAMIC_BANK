import "../../domain/entities/bank_service.dart";
import "../../../../core/theme/app_colors.dart";

import 'package:testflutter/l10n/app_localizations.dart';

// import '../../../../core/theme/app_colors.dart';
// import '../../domain/entities/bank_service.dart';
// import '../../domain/entities/dilog_class.dart';

//  final l10n = AppLocalizations.of()!;

// import 'package:flutter/material.dart';

class BankServicesData {
  // دالة تستقبل الـ context لتوليد القائمة مترجمة
  static BankService getServices(AppLocalizations l10n, int serviceStateIndex) {
    // final l10n = AppLocalizations.of(context)!;

    // !11////////////////////////////////////////////////////
    List bankServiceList = [
      BankService(
        title: l10n.transferBetweenMyAccounts,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/user_peer_transfer_flat.svg",
        iconColor: AppColors.lightGreen,
        servicesCatalog: 0,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.transferToAnotherCustomerAccount,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/user_peer_transfer.svg",
        iconColor: AppColors.skyBlue,
        servicesCatalog: 1,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.banking,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/cash_card_exchange.svg", // مسار افتراضي
        iconColor: AppColors.lightGreen, // لون افتراضي
        servicesCatalog: 2,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.openSubAccount,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/contract_signing_dollar.svg", // مسار افتراضي
        iconColor: AppColors.skyBlue, // لون افتراضي
        servicesCatalog: 3,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.labbaikDeposit,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/kaaba_islamic_icon.svg", // مسار افتراضي
        iconColor: AppColors.lightGreen, // لون افتراضي
        servicesCatalog: 4,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.investNow,
        subtitle: "سسس للي يسس",
        iconPath:
            "assets/ficons/financial_growth_investment.svg", // مسار افتراضي
        iconColor: AppColors.skyBlue, // لون افتراضي
        servicesCatalog: 5,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.accountStatement,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/invoice_bill_details.svg",
        iconColor: AppColors.coralRed,
        servicesCatalog: 6,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.currencyRatesIndex,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/currencyRatesIndex.svg", // مسار افتراضي
        iconColor: AppColors.lightGreen, // لون افتراضي
        servicesCatalog: 7,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.otherServices,
        subtitle: "سسس للي يسس",
        iconPath: "assets/ficons/stars_rating.svg", // مسار افتراضي
        iconColor: AppColors.skyBlue, // لون افتراضي
        servicesCatalog: 8,
        ishome: false,
        children: [],
      ),
    ];

    // Saba Express.. Sending Cash Wire To Name
    var siba_remit_children = [
      BankService(
        title: l10n.sendCashTransfersByName,
        subtitle: l10n.sendingCashWireToName,
        iconPath: "assets/ficons/quick_payment_card.svg",
        servicesCatalog: 3,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.payCashTransferToAccount,
        subtitle: l10n.sendingCashWireToName,
        iconPath: "assets/ficons/hand_holding_bill.svg",
        servicesCatalog: 3,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.statusOfTransfer,
        subtitle: l10n.sendingCashWireToName,
        iconPath: "assets/ficons/transaction_sync_success.svg",
        servicesCatalog: 3,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.cancelTransfer,
        subtitle: l10n.sendingCashWireToName,
        iconPath: "assets/ficons/cancel_transaction_refund.svg",
        servicesCatalog: 3,
        ishome: false,
        children: [],
      ),
    ];
    List sabaExpressList = [
      BankService(
        title: l10n.sibaRemit,
        subtitle: l10n.sibaRemit,
        iconPath: "assets/ficons/partnership_exchange_arrows.svg",
        servicesCatalog: 3,
        ishome: false,
        children: siba_remit_children,
      ),
      BankService(
        title: l10n.unifiedFastTransfers,
        subtitle: l10n.sibaRemit,
        iconPath: "assets/ficons/logo_saba_bank_icon_flat.svg",
        servicesCatalog: 4,
        ishome: false,
        children: [
          BankService(
            title: l10n.sendTransfer,
            subtitle: l10n.sibaRemit,
            iconPath: "assets/ficons/quick_payment_card.svg",
            servicesCatalog: 4,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.payCashTransferToAccount,
            subtitle: l10n.sibaRemit,
            iconPath: "assets/ficons/deposit_card_atm.svg",
            servicesCatalog: 4,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.cancelTransfer,
            subtitle: l10n.sibaRemit,
            iconPath: "assets/ficons/cancel_transaction_refund.svg",
            servicesCatalog: 4,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.withdrawTransferWithoutCardATM,
            subtitle: l10n.sibaRemit,
            iconPath: "assets/ficons/atm_locator_sign.svg",
            servicesCatalog: 4,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.statusOfTransfer,
            subtitle: l10n.sibaRemit,
            iconPath: "assets/ficons/transaction_sync_success.svg",
            servicesCatalog: 4,
            ishome: false,
            children: [],
          ),
          BankService(
            title: "------------------",
            subtitle: l10n.sibaRemit,
            iconPath: "assets/ficons/document_verified_1.svg",
            servicesCatalog: 4,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.transfersToBanksAndWallets,
        subtitle: l10n.sibaRemit,
        iconPath: "assets/ficons/bank_to_mobile_transfer.svg",
        servicesCatalog: 5,
        ishome: false,
        children: [
          BankService(
            title: l10n.transferToBanks,
            subtitle: l10n.transfersToBanksAndWallets,
            iconPath: "assets/ficons/bank_to_bank_transfer.svg",
            servicesCatalog: 555,
            ishome: false,
            children: [
              BankService(
                title: "bank 1",
                subtitle: l10n.transfersToBanksAndWallets,
                iconPath: "assets/ficons/bank_to_bank_transfer.svg",
                servicesCatalog: 555,
                ishome: false,
                children: [],
              ),
              BankService(
                title: "bank 2",
                subtitle: l10n.transfersToBanksAndWallets,
                iconPath: "assets/ficons/bank_to_bank_transfer.svg",
                servicesCatalog: 555,
                ishome: false,
                children: [],
              ),
            ],
          ),
          BankService(
            title: l10n.transferToWallets,
            subtitle: l10n.transfersToBanksAndWallets,
            iconPath: "assets/ficons/phone_to_phone_transfer.svg",
            servicesCatalog: 555,
            ishome: false,
            children: [
              BankService(
                title: "wlalet 1",
                subtitle: l10n.transfersToBanksAndWallets,
                iconPath: "assets/ficons/bank_to_bank_transfer.svg",
                servicesCatalog: 555,
                ishome: false,
                children: [],
              ),
              BankService(
                title: "wlalet 2",

                subtitle: l10n.transfersToBanksAndWallets,
                iconPath: "assets/ficons/bank_to_bank_transfer.svg",
                servicesCatalog: 555,
                ishome: false,
                children: [],
              ),
            ],
          ),
        ],
      ),
    ];

    List foreignTransfer = [
      BankService(
        title: l10n.requestForeignTransfer,
        subtitle: l10n.requestForeignTransfer,
        iconPath:
            "assets/ficons/externalTransfers/mobile_global_remittance.svg",
        servicesCatalog: 21,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.receiveForeignTransferToAccount,
        subtitle: l10n.somalia,
        iconPath: "assets/ficons/document_verified_1.svg",
        servicesCatalog: 21,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.sendWesternUnionTransfers,
        subtitle: l10n.shift,
        iconPath: "assets/ficons/externalTransfers/logo_saba_bank_icon.svg",

        servicesCatalog: 21,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.sendShiftTransfers,
        subtitle: l10n.somalia,
        iconPath: "assets/ficons/externalTransfers/logo_shift_remittance.svg",
        servicesCatalog: 21,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.inquireTransferStatus,
        subtitle: l10n.shift,
        iconPath: "assets/ficons/document_verified_1.svg",
        servicesCatalog: 21,
        ishome: false,
        children: [],
      ),
    ];

    List sabaPay = [
      BankService(
        title: l10n.payPurchaseTitle,
        subtitle: l10n.pay,
        iconPath: "assets/ficons/shopping_cart_payment.svg",
        iconColor: AppColors.lightGreen,
        servicesCatalog: 31,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.reports,
        subtitle: l10n.reports,
        iconPath: "assets/ficons/document_verified_1.svg",
        servicesCatalog: 32,
        ishome: false,
        children: [],
      ),
    ];

    List paymentsServices = [
      BankService(
        title: l10n.rechargeBalance,
        subtitle: l10n.rechargeAndPayment,
        iconPath: "assets/ficons/rechargeAndPayment/mobile_success_check.svg",
        iconColor: AppColors.skyBlue,
        servicesCatalog: 33,
        ishome: false,
        children: [
          BankService(
            title: l10n.yemenMobile,
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_yemen_mobile.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.sabafonBalance,
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_sabafon.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.sabafonCategories,
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_sabafon.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.rechargeBalance,
            subtitle: l10n.youBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_you_telecom.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: "YOU",
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_you_telecom.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.youPostpaid,
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_you_telecom.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.yFawri,
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_y_telecom.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.yPackages,
            subtitle: l10n.rechargeBalance,
            iconPath: "assets/ficons/rechargeAndPayment/logo_y_telecom.svg",
            iconColor: AppColors.skyBlue,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.payPackages,
        subtitle: l10n.rechargeAndPayment,
        iconPath: "assets/ficons/rechargeAndPayment/mobile_receipt_invoice.svg",
        iconColor: AppColors.coralRed,
        servicesCatalog: 33,
        ishome: false,
        children: [
          BankService(
            title: l10n.prepaidYemenMobilePackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_yemen_mobile.svg",
            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.postpaidYemenMobilePackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_yemen_mobile.svg",

            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.prepaidSabafonPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_sabafon.svg",
            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.postpaidSabafonPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_sabafon.svg",
            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.prepaidYouPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_you_telecom.svg",
            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.postpaidYouPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_you_telecom.svg",
            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.yPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/rechargeAndPayment/logo_y_telecom.svg",
            iconColor: AppColors.coralRed,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.internetAndLandline,
        subtitle: l10n.rechargeAndPayment,
        iconPath:
            "assets/ficons/rechargeAndPayment/international_call_telecom.svg",
        iconColor: AppColors.lightGreen,
        servicesCatalog: 33,
        ishome: false,
        children: [
          BankService(
            title: l10n.internet,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/document_verified_1.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.landline,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/document_verified_1.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.fiberInternet,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/document_verified_1.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.yemenWifiService,
            subtitle: l10n.rechargeAndPayment,
            iconPath: "assets/ficons/document_verified_1.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.yemenServices,
        subtitle: l10n.rechargeAndPayment,
        iconPath: "assets/ficons/rechargeAndPayment/logo_yemen_mobile_4g.svg",
        iconColor: AppColors.accentPurple,
        servicesCatalog: 33,
        ishome: false,
        children: [
          BankService(
            title: l10n.yemenPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath:
                "assets/ficons/rechargeAndPayment/logo_yemen_mobile_4g.svg",
            iconColor: AppColors.accentPurple,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.yemenCallCredit,
            subtitle: l10n.rechargeAndPayment,
            iconPath:
                "assets/ficons/rechargeAndPayment/logo_yemen_mobile_4g.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.changeYemenPackages,
            subtitle: l10n.rechargeAndPayment,
            iconPath:
                "assets/ficons/rechargeAndPayment/logo_yemen_mobile_4g.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.changeAndPayYemenInternetPackage,
            subtitle: l10n.rechargeAndPayment,
            iconPath:
                "assets/ficons/rechargeAndPayment/logo_yemen_mobile_4g.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.changeAndPayYemenVoicePackage,
            subtitle: l10n.rechargeAndPayment,
            iconPath:
                "assets/ficons/rechargeAndPayment/logo_yemen_mobile_4g.svg",
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.waterAndElectricityBills,
        subtitle: l10n.rechargeAndPayment,
        iconPath:
            "assets/ficons/rechargeAndPayment/energy_electricity_bolt.svg",
        iconColor: AppColors.accentPurple,
        servicesCatalog: 33,
        ishome: false,
        children: [
          BankService(
            title: l10n.governmentElectricityBills,
            subtitle: l10n.waterAndElectricityBills,
            iconPath:
                "assets/ficons/rechargeAndPayment/utility_electricity_bill_details.svg",
            iconColor: AppColors.accentPurple,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.waterBills,
            subtitle: l10n.waterAndElectricityBills,
            iconPath:
                "assets/ficons/rechargeAndPayment/utility_water_bill_details.svg",
            iconColor: AppColors.accentPurple,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.commercialElectricityBills,
            subtitle: l10n.waterAndElectricityBills,
            iconPath:
                "assets/ficons/rechargeAndPayment/utility_electricity_bill_details.svg",
            iconColor: AppColors.accentPurple,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.publicElectricityCorporationPrepaid,
            subtitle: l10n.waterAndElectricityBills,
            iconPath:
                "assets/ficons/rechargeAndPayment/logo_pec_electricity.svg",
            iconColor: AppColors.accentPurple,
            servicesCatalog: 33,
            ishome: false,
            children: [],
          ),
        ],
      ),
    ];

    List bankingService = [
      BankService(
        title: l10n.payments,
        subtitle: l10n.payments,
        iconPath: "assets/ficons/otherServices/receive_cash_hand.svg",
        servicesCatalog: 31,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.requestBankingServices,
        subtitle: l10n.requestBankingServices,
        iconPath: "assets/ficons/otherServices/clipboard_checked.svg",
        servicesCatalog: 32,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.ourSocialMediaPages,
        subtitle: l10n.ourSocialMediaPages,
        iconPath: "assets/ficons/otherServices/chat_communication_app.svg",
        servicesCatalog: 33,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.addAlert,
        subtitle: l10n.addAlert,
        iconPath: "assets/ficons/otherServices/notification_bell.svg",
        servicesCatalog: 33,
        ishome: false,
        children: [],
      ),
    ];

    // !\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\|||||||||||||||||||||||||||||||||||||||||||

    final BankService home;
    var cardManagementchildren = [
      BankService(
        title: l10n.creditCards,
        subtitle: l10n.cardManagement,
        iconPath: "assets/ficons/cardManagement/payment_cards_coins.svg",
        servicesCatalog: 555,
        ishome: false,
        children: [
          BankService(
            title: l10n.requestNewVirtualCard,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.editCardLimit,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.temporaryCardSuspension,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.permanentCardSuspension,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.requestCardInvoice,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.inquireMyCards,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.creditCards,
        subtitle: l10n.cardManagement,
        iconPath: "assets/ficons/cardManagement/cheque_book.svg",
        servicesCatalog: 555,
        ishome: false,
        children: [
          BankService(
            title: l10n.requestNewCard,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.linkMyAccountWithCard,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.temporaryCardSuspension,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.permanentCardSuspension,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),

          BankService(
            title: l10n.inquireMyCards,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.creditCards,
        subtitle: l10n.cardManagement,
        iconPath: "assets/ficons/cardManagement/bank_cards_group.svg",
        servicesCatalog: 555,
        ishome: false,
        children: [
          BankService(
            title: l10n.requestNewVirtualCard,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.topUpCardBalance,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.withdrawCardBalance,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.inquireCardBalance,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.temporaryCardSuspension,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.permanentCardSuspension,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.requestCardInvoice,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.inquireMyCards,
            subtitle: '',
            iconPath: '',
            servicesCatalog: 555,
            ishome: false,
            children: [],
          ),
        ],
      ),
    ];
    var digitalFinanceChildren = [
      BankService(
        title: l10n.requestFinancing,
        subtitle: l10n.digitalFinance,
        iconPath: "assets/ficons/digitalFinance/invoice_payment_online.svg",
        servicesCatalog: 10,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.requestBankGuarantee,

        subtitle: l10n.digitalFinance,
        iconPath: "assets/ficons/digitalFinance/bank_invoice_status.svg",
        servicesCatalog: 10,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.bankGuaranteeFullCover,

        subtitle: l10n.digitalFinance,
        iconPath: "assets/ficons/digitalFinance/bank_verified_document.svg",
        servicesCatalog: 10,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.payFinancingInstallments,

        subtitle: l10n.digitalFinance,
        iconPath: "assets/ficons/digitalFinance/cash_in_hand.svg",
        servicesCatalog: 10,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.financialPosition,
        subtitle: l10n.digitalFinance,
        iconPath: "assets/ficons/digitalFinance/receive_money_hand.svg",
        servicesCatalog: 10,
        ishome: false,
        children: [],
      ),
    ];
    var cashWithdrawalChildren = [
      BankService(
        title: l10n.requestCashWithdrawal,
        subtitle: l10n.cashWithdrawal,
        iconPath: "assets/ficons/cashWithdrawal/cash_transfer_hand_to_hand.svg",
        servicesCatalog: 6,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.atmWithdrawalS,
        subtitle: l10n.cashWithdrawal,
        iconPath: "assets/ficons/cashWithdrawal/atm_withdraw.svg",
        servicesCatalog: 6,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.atmWithdrawalY,
        subtitle: l10n.cashWithdrawal,
        iconPath: "assets/ficons/cashWithdrawal/atm_machine_front.svg",
        servicesCatalog: 6,
        ishome: false,
        children: [],
      ),
    ];
    var onlinePurchaseChildren = [
      BankService(
        title: l10n.purchaseCode,
        subtitle: l10n.onlinePurchase,
        iconPath: "assets/ficons/qr_code.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 8,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.electronicCards,
        subtitle: l10n.onlinePurchase,
        iconPath: "assets/ficons/contactless_payment_card.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 8,
        ishome: false,
        children: [],
      ),
    ];
    var entertainmentServicesChildren = [
      BankService(
        title: l10n.games,
        subtitle: l10n.entertainmentServices,
        iconPath: "assets/ficons/entertainmentServices/community_support.svg",
        servicesCatalog: 9,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.internetCards,
        subtitle: l10n.entertainmentServices,
        iconPath: "assets/ficons/entertainmentServices/card_in_hand.svg",
        servicesCatalog: 9,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.applications,
        subtitle: l10n.entertainmentServices,
        iconPath: "assets/ficons/entertainmentServices/play_store_icon.svg",
        servicesCatalog: 9,
        ishome: false,
        children: [],
      ),
    ];
    var accountManagementChildren = [
      BankService(
        title: l10n.updateApplication,
        subtitle: l10n.accountManagement,
        iconPath: "assets/ficons/accountManagement/mobile_transfer_sync.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 12,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.privacyAndSecurity,

        subtitle: l10n.accountManagement,
        iconPath: "assets/ficons/accountManagement/security_shield_pin.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 555,
        ishome: false,
        children: [
          BankService(
            title: l10n.changeConfirmationCode,

            subtitle: '',
            iconPath: '',

            servicesCatalog: 12,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.useFingerprintForLogin,

            subtitle: '',
            iconPath: '',

            servicesCatalog: 12,
            ishome: false,
            children: [],
          ),
          BankService(
            title: l10n.useFingerprintToConfirmTransactions,

            subtitle: '',
            iconPath: '',

            servicesCatalog: 12,
            ishome: false,
            children: [],
          ),
        ],
      ),
      BankService(
        title: l10n.supportAndHelp,

        subtitle: l10n.accountManagement,
        iconPath:
            "assets/ficons/accountManagement/customer_support_headset.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 12,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.shareApplication,
        subtitle: l10n.accountManagement,
        iconPath: "assets/ficons/accountManagement/arrow_forward_shield.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 12,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.requestAppCancellation,
        subtitle: l10n.accountManagement,
        iconPath: "assets/ficons/accountManagement/tap_to_play_mobile.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 12,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.termsAndConditions,
        subtitle: l10n.termsAndConditions,
        iconPath: "assets/ficons/accountManagement/legal_terms_regulations.svg",
        iconColor: AppColors.primary,
        servicesCatalog: 12,
        ishome: false,
        children: [],
      ),
      BankService(
        title: l10n.logout,
        subtitle: l10n.logout,
        iconPath: "assets/ficons/accountManagement/power_off_logout.svg",
        servicesCatalog: 12,
        ishome: false,
        children: [],
      ),
    ];
    home = BankService(
      title: l10n.transferTitle,
      subtitle: l10n.transferThroughAccount,
      iconPath: "assets/ficons/Transfer_Through_Account_1.svg",
      iconColor: AppColors.sand, // تم التعديل هنا للخدمة الرئيسية
      servicesCatalog: 0,
      ishome: true,
      parint: null,
      children: [
        // 1. خدمات بنكية
        BankService(
          title: "",
          subtitle: l10n.bankingServices,
          iconPath: "assets/ficons/bank_building.svg",
          iconColor: AppColors.primary,
          servicesCatalog: 1,
          ishome: false,
          children: bankServiceList,
        ),

        // 2. سبأ تحويل
        BankService(
          title: '',
          subtitle: l10n.sibaRemit,
          iconPath: 'assets/ficons/logo_sib_remit.svg',
          iconColor: AppColors.sand, // استخدمنا اللون الرملي ليتناسب مع الشعار
          servicesCatalog: 2,
          ishome: false,
          children: sabaExpressList,
        ),

        // 3. الشحن والسداد
        BankService(
          title: '',
          subtitle: l10n.rechargeAndPayment,
          iconPath: "assets/ficons/bill_invoice_simple.svg",
          iconColor: AppColors.primary,
          servicesCatalog: 3,
          ishome: false,
          children: paymentsServices,
        ),

        // 4. الحوالات الخارجية
        BankService(
          title: '',
          subtitle: l10n.externalTransfers,
          iconPath: "assets/ficons/global_transfer_sync.svg",
          iconColor: AppColors.sand,
          servicesCatalog: 4,
          ishome: false,
          children: foreignTransfer,
        ),

        // 5. إدارة البطائق
        BankService(
          title: '',
          subtitle: l10n.cardManagement,
          iconPath: "assets/ficons/credit_card_0.svg",
          iconColor: AppColors.sand,
          servicesCatalog: 5,
          ishome: false,
          children: cardManagementchildren,
        ),

        // 6. السحب النقدي
        BankService(
          title: '',
          subtitle: l10n.cashWithdrawal,
          iconPath: "assets/ficons/withdraw_money_hand.svg",
          iconColor: AppColors.primary,
          servicesCatalog: 6,
          ishome: false,
          children: cashWithdrawalChildren,
        ),

        // 7. سبأ باي
        BankService(
          title: '',
          subtitle: l10n.sibaPay,
          iconPath: "assets/ficons/shopping_cart.svg",
          iconColor:
              AppColors.sand, // اللون الرملي لأن الأيقونة بالكامل بهذا اللون
          servicesCatalog: 7,
          ishome: false,
          children: sabaPay,
        ),

        // 8. الشراء أونلاين
        BankService(
          title: '',
          subtitle: l10n.onlinePurchase,
          iconPath: "assets/ficons/scan_pay_shopping.svg",
          iconColor: AppColors.primary,
          servicesCatalog: 8,
          ishome: false,
          children: onlinePurchaseChildren,
        ),

        // 9. خدمات الترفية
        BankService(
          title: '',
          subtitle: l10n.entertainmentServices,
          iconPath: "assets/ficons/gamepad_gaming.svg",
          iconColor: AppColors.sand,
          servicesCatalog: 9,
          ishome: false,
          children: entertainmentServicesChildren,
        ),

        // 10. التمويل الرقمي
        BankService(
          title: '',
          subtitle: l10n.digitalFinance,
          iconPath: "assets/ficons/money_bag.svg",
          servicesCatalog: 10,
          ishome: false,
          children: digitalFinanceChildren,
        ),

        // 11. سجل العمليات
        BankService(
          title: '',
          subtitle: l10n.operationsLog,
          iconPath: "assets/ficons/document_verified_1.svg",
          iconColor: AppColors.sand,
          servicesCatalog: 11,
          ishome: false,
          children: [
            BankService(
              title: '',
              subtitle: '................',
              iconPath: "assets/ficons/help_faq_document.svg",
              iconColor: AppColors.sand,
              servicesCatalog: 11,
              ishome: false,
              children: [],
            ),
          ],
        ),

        // 12. خدمات آخرى
        BankService(
          title: '',
          subtitle: l10n.otherServices,
          iconPath: "assets/ficons/saba_geometric_pattern.svg",
          iconColor: AppColors.primary,
          servicesCatalog: 12,
          ishome: false,
          children: bankingService,
        ),
        // 13.ادراة الحساب
        BankService(
          title: '',
          subtitle: l10n.accountManagement,
          iconPath: "assets/ficons/saba_geometric_pattern.svg",
          iconColor: AppColors.primary,
          servicesCatalog: 12,
          ishome: false,
          children: accountManagementChildren,
        ),
      ],
    );

    // !\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\|||||||||||||||||||||||||||||||||||||||||||

    return home;
  }
}
