import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// Account Management
  ///
  /// In en, this message translates to:
  /// **'Account Management'**
  String get accountManagement;

  /// Account Merchant No
  ///
  /// In en, this message translates to:
  /// **'Account Merchant NO.'**
  String get accountMerchantNo;

  /// Account No
  ///
  /// In en, this message translates to:
  /// **'Account NO.'**
  String get accountNo;

  /// Account Statement
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT STATEMENT'**
  String get accountStatement;

  /// Account Statement Detailed
  ///
  /// In en, this message translates to:
  /// **'Account statement (with filtering and exporting)'**
  String get accountStatementDetailed;

  /// Account Type Current
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get accountTypeCurrent;

  /// Add
  ///
  /// In en, this message translates to:
  /// **'ADD'**
  String get add;

  /// Add Alert
  ///
  /// In en, this message translates to:
  /// **'Add Alert'**
  String get addAlert;

  /// Add New Cashier
  ///
  /// In en, this message translates to:
  /// **'ADD NEW CASHIER'**
  String get addNewCashier;

  /// Adsl
  ///
  /// In en, this message translates to:
  /// **'ADSL'**
  String get adsl;

  /// Alternative Atm Card
  ///
  /// In en, this message translates to:
  /// **'Alternative ATM Card'**
  String get alternativeAtmCard;

  /// Amount
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// Applications
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// Are You Sure
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// Atm Cards
  ///
  /// In en, this message translates to:
  /// **'ATM Cards'**
  String get atmCards;

  /// Atm Withdrawal S
  ///
  /// In en, this message translates to:
  /// **'(ATM Withdrawal) S'**
  String get atmWithdrawalS;

  /// Atm Withdrawal Y
  ///
  /// In en, this message translates to:
  /// **'(ATM Withdrawal) Y'**
  String get atmWithdrawalY;

  /// Available Balance
  ///
  /// In en, this message translates to:
  /// **'Available Balance'**
  String get availableBalance;

  /// Bank Guarantee Full Cover
  ///
  /// In en, this message translates to:
  /// **'Bank Guarantee Issuance (100% cash margin with limit)'**
  String get bankGuaranteeFullCover;

  /// Banking
  ///
  /// In en, this message translates to:
  /// **'Currency Exchange'**
  String get banking;

  /// Banking Service Requests
  ///
  /// In en, this message translates to:
  /// **'Banking Service Requests'**
  String get bankingServiceRequests;

  /// Banking Services
  ///
  /// In en, this message translates to:
  /// **'Banking Services'**
  String get bankingServices;

  /// Beneficiary Mobile
  ///
  /// In en, this message translates to:
  /// **'Beneficiary’s Mobile'**
  String get beneficiaryMobile;

  /// Beneficiary Mobile No
  ///
  /// In en, this message translates to:
  /// **'Beneficiary’s Mobile NO.'**
  String get beneficiaryMobileNo;

  /// Bill No
  ///
  /// In en, this message translates to:
  /// **'Bill NO.'**
  String get billNo;

  /// Cancel
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancel;

  /// Cancel Transfer
  ///
  /// In en, this message translates to:
  /// **'Cancel Transfer'**
  String get cancelTransfer;

  /// Card Management
  ///
  /// In en, this message translates to:
  /// **'Card Management'**
  String get cardManagement;

  /// Cash Withdrawal
  ///
  /// In en, this message translates to:
  /// **'Cash Withdrawal'**
  String get cashWithdrawal;

  /// Change And Pay Yemen Internet Package
  ///
  /// In en, this message translates to:
  /// **'Change & Pay Yemen Internet Package'**
  String get changeAndPayYemenInternetPackage;

  /// Change And Pay Yemen Voice Package
  ///
  /// In en, this message translates to:
  /// **'Change & Pay Yemen Voice Package'**
  String get changeAndPayYemenVoicePackage;

  /// Change Confirmation Code
  ///
  /// In en, this message translates to:
  /// **'Change Confirmation Code'**
  String get changeConfirmationCode;

  /// Change Language
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// Change Yemen Packages
  ///
  /// In en, this message translates to:
  /// **'Change Yemen Packages'**
  String get changeYemenPackages;

  /// Cheque Book
  ///
  /// In en, this message translates to:
  /// **'Cheque Book'**
  String get chequeBook;

  /// Cheque Books No
  ///
  /// In en, this message translates to:
  /// **'Cheque Books NO.'**
  String get chequeBooksNo;

  /// Choose Account
  ///
  /// In en, this message translates to:
  /// **'Choose account'**
  String get chooseAccount;

  /// Choose Point
  ///
  /// In en, this message translates to:
  /// **'Choose Point..'**
  String get choosePoint;

  /// Commercial Electricity Bills
  ///
  /// In en, this message translates to:
  /// **'Commercial Electricity Bills'**
  String get commercialElectricityBills;

  /// Confirm
  ///
  /// In en, this message translates to:
  /// **'CONFIRM'**
  String get confirm;

  /// Confirm Reactivate Point
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reactivate the point?'**
  String get confirmReactivatePoint;

  /// Create Account
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Credit Cards
  ///
  /// In en, this message translates to:
  /// **'Credit Cards'**
  String get creditCards;

  /// Currency Rates Index
  ///
  /// In en, this message translates to:
  /// **'Exchange Rates Index'**
  String get currencyRatesIndex;

  /// Customer Service
  ///
  /// In en, this message translates to:
  /// **'Customer Service'**
  String get customerService;

  /// Digital Finance
  ///
  /// In en, this message translates to:
  /// **'Digital Finance'**
  String get digitalFinance;

  /// Edit Card Limit
  ///
  /// In en, this message translates to:
  /// **'Edit Card Limit'**
  String get editCardLimit;

  /// Edit Point
  ///
  /// In en, this message translates to:
  /// **'Edit Point..'**
  String get editPoint;

  /// Electricity
  ///
  /// In en, this message translates to:
  /// **'ELECTRICITY'**
  String get electricity;

  /// Electronic Cards
  ///
  /// In en, this message translates to:
  /// **'Electronic Cards'**
  String get electronicCards;

  /// Electronics Card
  ///
  /// In en, this message translates to:
  /// **'Electronics Card'**
  String get electronicsCard;

  /// Enter Saba Cash Number
  ///
  /// In en, this message translates to:
  /// **'Enter Saba Cash Number'**
  String get enterSabaCashNumber;

  /// Enter Transfer Number
  ///
  /// In en, this message translates to:
  /// **'Enter Transfer Number'**
  String get enterTransferNumber;

  /// Entertainment Services
  ///
  /// In en, this message translates to:
  /// **'Entertainment Services'**
  String get entertainmentServices;

  /// External Transfers
  ///
  /// In en, this message translates to:
  /// **'External Transfers'**
  String get externalTransfers;

  /// Fiber Internet
  ///
  /// In en, this message translates to:
  /// **'Fiber Internet'**
  String get fiberInternet;

  /// Financial Position
  ///
  /// In en, this message translates to:
  /// **'Financial Position'**
  String get financialPosition;

  /// Fingerprint Login
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get fingerprintLogin;

  /// Foreign Transfer Title
  ///
  /// In en, this message translates to:
  /// **'Foreign Transfer..'**
  String get foreignTransferTitle;

  /// Foreign Transfers
  ///
  /// In en, this message translates to:
  /// **'Foreign Transfers'**
  String get foreignTransfers;

  /// Forgot Password
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// From Account
  ///
  /// In en, this message translates to:
  /// **'From account'**
  String get fromAccount;

  /// From Date
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromDate;

  /// Games
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// Government Electricity Bills
  ///
  /// In en, this message translates to:
  /// **'Government Electricity Bills'**
  String get governmentElectricityBills;

  /// Hello
  ///
  /// In en, this message translates to:
  /// **'Hello, Please login to your account'**
  String get hello;

  /// Hello World
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;

  /// Inquire Card Balance
  ///
  /// In en, this message translates to:
  /// **'Inquire Card Balance'**
  String get inquireCardBalance;

  /// Inquire My Cards
  ///
  /// In en, this message translates to:
  /// **'Inquiry about My Cards'**
  String get inquireMyCards;

  /// Inquire Transfer Status
  ///
  /// In en, this message translates to:
  /// **'Inquire about Transfer Status'**
  String get inquireTransferStatus;

  /// Internet
  ///
  /// In en, this message translates to:
  /// **'Internet'**
  String get internet;

  /// Internet And Landline
  ///
  /// In en, this message translates to:
  /// **'Internet & Landline'**
  String get internetAndLandline;

  /// Internet Cards
  ///
  /// In en, this message translates to:
  /// **'Internet Cards'**
  String get internetCards;

  /// Invest Now
  ///
  /// In en, this message translates to:
  /// **'Invest Now'**
  String get investNow;

  /// Labbaik Deposit
  ///
  /// In en, this message translates to:
  /// **'Labbaik Deposit'**
  String get labbaikDeposit;

  /// Landline
  ///
  /// In en, this message translates to:
  /// **'Landline'**
  String get landline;

  /// Link My Account With Card
  ///
  /// In en, this message translates to:
  /// **'Link My Account with Card'**
  String get linkMyAccountWithCard;

  /// Login Button
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// Logout
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Managing
  ///
  /// In en, this message translates to:
  /// **'Managing'**
  String get managing;

  /// Max Bank Statement Interval
  ///
  /// In en, this message translates to:
  /// **'Max Bank Statement interval is 30 Days'**
  String get maxBankStatementInterval;

  /// Name Of Beneficiary
  ///
  /// In en, this message translates to:
  /// **'Name of beneficiary'**
  String get nameOfBeneficiary;

  /// Name Of Beneficiary Cash
  ///
  /// In en, this message translates to:
  /// **'Name of Beneficiary'**
  String get nameOfBeneficiaryCash;

  /// Name Of Point
  ///
  /// In en, this message translates to:
  /// **'NAME OF POINT:'**
  String get nameOfPoint;

  /// New Cashier
  ///
  /// In en, this message translates to:
  /// **'New Cashier..'**
  String get newCashier;

  /// No
  ///
  /// In en, this message translates to:
  /// **'NO.'**
  String get no;

  /// Offline Login
  ///
  /// In en, this message translates to:
  /// **'Offline Login'**
  String get offlineLogin;

  /// Ok
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Online Purchasing
  ///
  /// In en, this message translates to:
  /// **'Online Purchase'**
  String get onlinePurchase;

  /// Open Sub Account
  ///
  /// In en, this message translates to:
  /// **'Open sub-account'**
  String get openSubAccount;

  /// Operation Successful
  ///
  /// In en, this message translates to:
  /// **'Thank You.. The operation was successful'**
  String get operationSuccessful;

  /// Operations Log / Transaction History
  ///
  /// In en, this message translates to:
  /// **'Operations Log'**
  String get operationsLog;

  /// Other Services
  ///
  /// In en, this message translates to:
  /// **'Other Services'**
  String get otherServices;

  /// Our Social Media Pages
  ///
  /// In en, this message translates to:
  /// **'Our Pages on Social Media'**
  String get ourSocialMediaPages;

  /// Paid
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// Papers
  ///
  /// In en, this message translates to:
  /// **'Papers'**
  String get papers;

  /// Password Placeholder
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get passwordPlaceholder;

  /// Pay
  ///
  /// In en, this message translates to:
  /// **'PAY'**
  String get pay;

  /// Pay Cash Transfer To Account
  ///
  /// In en, this message translates to:
  /// **'Pay Cash Transfer to Account'**
  String get payCashTransferToAccount;

  /// Pay Electricity Bill
  ///
  /// In en, this message translates to:
  /// **'Payment Electricity Bill'**
  String get payElectricityBill;

  /// Pay Financing Installments
  ///
  /// In en, this message translates to:
  /// **'Pay Financing Installments'**
  String get payFinancingInstallments;

  /// Pay Net Adsl
  ///
  /// In en, this message translates to:
  /// **'Payment Net ADSL'**
  String get payNetAdsl;

  /// Pay Packages
  ///
  /// In en, this message translates to:
  /// **'Pay Packages'**
  String get payPackages;

  /// Pay Purchase Title
  ///
  /// In en, this message translates to:
  /// **'Pay Purchase..'**
  String get payPurchaseTitle;

  /// Pay Purchases Title
  ///
  /// In en, this message translates to:
  /// **'Pay purchases..'**
  String get payPurchasesTitle;

  /// Pay Transfer To Account
  ///
  /// In en, this message translates to:
  /// **'Pay Transfer to Account'**
  String get payTransferToAccount;

  /// Payments
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// Payments Services
  ///
  /// In en, this message translates to:
  /// **'Payments Services'**
  String get paymentsServices;

  /// Payments Title
  ///
  /// In en, this message translates to:
  /// **'Payments..'**
  String get paymentsTitle;

  /// Permanent Card Suspension
  ///
  /// In en, this message translates to:
  /// **'Permanent Card Suspension'**
  String get permanentCardSuspension;

  /// Phone
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// Phone No
  ///
  /// In en, this message translates to:
  /// **'Phone NO.'**
  String get phoneNo;

  /// Pioneers
  ///
  /// In en, this message translates to:
  /// **'Pioneers'**
  String get pioneers;

  /// Please Login
  ///
  /// In en, this message translates to:
  /// **'Please login to your account'**
  String get pleaseLogin;

  /// Point
  ///
  /// In en, this message translates to:
  /// **'POINT'**
  String get point;

  /// Point Activated
  ///
  /// In en, this message translates to:
  /// **'Your Point Activated'**
  String get pointActivated;

  /// Point No Default
  ///
  /// In en, this message translates to:
  /// **'Point NO.. Default..'**
  String get pointNoDefault;

  /// Points Reports
  ///
  /// In en, this message translates to:
  /// **'POINTS REPORTS'**
  String get pointsReports;

  /// Postpaid Sabafon Packages
  ///
  /// In en, this message translates to:
  /// **'Postpaid Sabafon Packages'**
  String get postpaidSabafonPackages;

  /// Postpaid Yemen Mobile Packages
  ///
  /// In en, this message translates to:
  /// **'Postpaid Yemen Mobile Packages'**
  String get postpaidYemenMobilePackages;

  /// Postpaid You Packages
  ///
  /// In en, this message translates to:
  /// **'Postpaid YOU Packages'**
  String get postpaidYouPackages;

  /// Prepaid Sabafon Packages
  ///
  /// In en, this message translates to:
  /// **'Prepaid Sabafon Packages'**
  String get prepaidSabafonPackages;

  /// Prepaid Yemen Mobile Packages
  ///
  /// In en, this message translates to:
  /// **'Prepaid Yemen Mobile Packages'**
  String get prepaidYemenMobilePackages;

  /// Prepaid You Packages
  ///
  /// In en, this message translates to:
  /// **'Prepaid YOU Packages'**
  String get prepaidYouPackages;

  /// Privacy And Security
  ///
  /// In en, this message translates to:
  /// **'Privacy & Security'**
  String get privacyAndSecurity;

  /// Public Electricity Corporation Prepaid
  ///
  /// In en, this message translates to:
  /// **'Public Electricity Corporation & Prepaid'**
  String get publicElectricityCorporationPrepaid;

  /// Purchase Code
  ///
  /// In en, this message translates to:
  /// **'Purchase Code'**
  String get purchaseCode;

  /// Ready To Pay
  ///
  /// In en, this message translates to:
  /// **'Ready to Pay'**
  String get readyToPay;

  /// Real Estate Investment And Finance
  ///
  /// In en, this message translates to:
  /// **'Real Estate Investment & Financing'**
  String get realEstateInvestmentAndFinance;

  /// Receive Foreign Transfer To Account
  ///
  /// In en, this message translates to:
  /// **'Receive Foreign Transfer to Account'**
  String get receiveForeignTransferToAccount;

  /// Recharge and Payment
  ///
  /// In en, this message translates to:
  /// **'Recharge and Payment'**
  String get rechargeAndPayment;

  /// Recharge Balance
  ///
  /// In en, this message translates to:
  /// **'Recharge Balance'**
  String get rechargeBalance;

  /// Reports
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// Request App Cancellation
  ///
  /// In en, this message translates to:
  /// **'Request App Deletion'**
  String get requestAppCancellation;

  /// Request Bank Guarantee
  ///
  /// In en, this message translates to:
  /// **'Request Bank Guarantee Issuance'**
  String get requestBankGuarantee;

  /// Request Banking Services
  ///
  /// In en, this message translates to:
  /// **'Request Banking Services'**
  String get requestBankingServices;

  /// Request Card Invoice
  ///
  /// In en, this message translates to:
  /// **'Request Card Invoice'**
  String get requestCardInvoice;

  /// Request Cash Withdrawal
  ///
  /// In en, this message translates to:
  /// **'Request Cash Withdrawal'**
  String get requestCashWithdrawal;

  /// Request Financing
  ///
  /// In en, this message translates to:
  /// **'Request Financing'**
  String get requestFinancing;

  /// Request Foreign Transfer
  ///
  /// In en, this message translates to:
  /// **'Request Foreign Transfer'**
  String get requestForeignTransfer;

  /// Request Invoice
  ///
  /// In en, this message translates to:
  /// **'Request Invoice'**
  String get requestInvoice;

  /// Request New Card
  ///
  /// In en, this message translates to:
  /// **'Request New Card'**
  String get requestNewCard;

  /// Request New Virtual Card
  ///
  /// In en, this message translates to:
  /// **'Request New Virtual Card'**
  String get requestNewVirtualCard;

  /// Request Title
  ///
  /// In en, this message translates to:
  /// **'Request..'**
  String get requestTitle;

  /// Saba African Bank
  ///
  /// In en, this message translates to:
  /// **'Saba African Bank'**
  String get sabaAfricanBank;

  /// Saba Express
  ///
  /// In en, this message translates to:
  /// **'Saba Express'**
  String get sabaExpress;

  /// Saba Express Title
  ///
  /// In en, this message translates to:
  /// **'Saba Express..'**
  String get sabaExpressTitle;

  /// Saba Pay
  ///
  /// In en, this message translates to:
  /// **'Saba Pay'**
  String get sabaPay;

  /// Sabafon Balance
  ///
  /// In en, this message translates to:
  /// **'Sabafon Balance'**
  String get sabafonBalance;

  /// Sabafon Categories
  ///
  /// In en, this message translates to:
  /// **'Sabafon Categories'**
  String get sabafonCategories;

  /// Save
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get save;

  /// Save Pdf
  ///
  /// In en, this message translates to:
  /// **'SAVE PDF'**
  String get savePdf;

  /// Save Pdf Or Send Email
  ///
  /// In en, this message translates to:
  /// **'You Can Save PDF or Send it to Email'**
  String get savePdfOrSendEmail;

  /// Select Point No
  ///
  /// In en, this message translates to:
  /// **'Select Point NO.'**
  String get selectPointNo;

  /// Send
  ///
  /// In en, this message translates to:
  /// **'SEND'**
  String get send;

  /// Send By Title
  ///
  /// In en, this message translates to:
  /// **'Send by..'**
  String get sendByTitle;

  /// Send Cash Transfers By Name
  ///
  /// In en, this message translates to:
  /// **'Send Cash Transfers by Name'**
  String get sendCashTransfersByName;

  /// Send Email
  ///
  /// In en, this message translates to:
  /// **'SEND EMAIL'**
  String get sendEmail;

  /// Send Money To Somalia
  ///
  /// In en, this message translates to:
  /// **'Send Money to Somalia..'**
  String get sendMoneyToSomalia;

  /// Send Money To Yemen
  ///
  /// In en, this message translates to:
  /// **'Send Money to Yemen..'**
  String get sendMoneyToYemen;

  /// Send Shift Transfers
  ///
  /// In en, this message translates to:
  /// **'Send Shift Transfers'**
  String get sendShiftTransfers;

  /// Send To The World By Title
  ///
  /// In en, this message translates to:
  /// **'Send to the world by..'**
  String get sendToTheWorldByTitle;

  /// Send Transfer
  ///
  /// In en, this message translates to:
  /// **'Send Transfer'**
  String get sendTransfer;

  /// Send Western Union Transfers
  ///
  /// In en, this message translates to:
  /// **'Send Western Union Transfers'**
  String get sendWesternUnionTransfers;

  /// Sending Cash
  ///
  /// In en, this message translates to:
  /// **'SENDING CASH'**
  String get sendingCash;

  /// Sending Cash Wire To Name
  ///
  /// In en, this message translates to:
  /// **'Sending Cash Wire To Name'**
  String get sendingCashWireToName;

  /// Services Title
  ///
  /// In en, this message translates to:
  /// **'Services..'**
  String get servicesTitle;

  /// Share Application
  ///
  /// In en, this message translates to:
  /// **'Share Application'**
  String get shareApplication;

  /// Shift
  ///
  /// In en, this message translates to:
  /// **'SHIFT'**
  String get shift;

  /// Saba Pay
  ///
  /// In en, this message translates to:
  /// **'Saba Pay'**
  String get sibaPay;

  /// Saba Remit
  ///
  /// In en, this message translates to:
  /// **'Saba Remit'**
  String get sibaRemit;

  /// Somalia
  ///
  /// In en, this message translates to:
  /// **'SOMALIA'**
  String get somalia;

  /// Statement Title
  ///
  /// In en, this message translates to:
  /// **'Statement..'**
  String get statementTitle;

  /// Status Of Transfer
  ///
  /// In en, this message translates to:
  /// **'The status of transfer'**
  String get statusOfTransfer;

  /// Stop Point
  ///
  /// In en, this message translates to:
  /// **'Stop Point'**
  String get stopPoint;

  /// Support And Help
  ///
  /// In en, this message translates to:
  /// **'Support & Help'**
  String get supportAndHelp;

  /// Suspension Atm Card
  ///
  /// In en, this message translates to:
  /// **'Suspension ATM Card'**
  String get suspensionAtmCard;

  /// Temporary Card Suspension
  ///
  /// In en, this message translates to:
  /// **'Temporary Card Suspension'**
  String get temporaryCardSuspension;

  /// Terms And Conditions
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// Thank You
  ///
  /// In en, this message translates to:
  /// **'Thank You..'**
  String get thankYou;

  /// The Fees
  ///
  /// In en, this message translates to:
  /// **'The Fees'**
  String get theFees;

  /// This Transfer
  ///
  /// In en, this message translates to:
  /// **'This Transfer '**
  String get thisTransfer;

  /// To Account
  ///
  /// In en, this message translates to:
  /// **'To account'**
  String get toAccount;

  /// To Date
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toDate;

  /// Top Up Card Balance
  ///
  /// In en, this message translates to:
  /// **'Top-up Card Balance'**
  String get topUpCardBalance;

  /// Transfer
  ///
  /// In en, this message translates to:
  /// **'TRANSFER'**
  String get transfer;

  /// Transfer Between My Accounts
  ///
  /// In en, this message translates to:
  /// **'Transfer between my accounts'**
  String get transferBetweenMyAccounts;

  /// Transfer Cancel
  ///
  /// In en, this message translates to:
  /// **'TRANSFER CANCELLED'**
  String get transferCancel;

  /// Transfer No
  ///
  /// In en, this message translates to:
  /// **'Transfer NO.'**
  String get transferNo;

  /// Transfer Status
  ///
  /// In en, this message translates to:
  /// **'TRANSFER STATUS'**
  String get transferStatus;

  /// Transfer Through Account
  ///
  /// In en, this message translates to:
  /// **'Transfer Through Account'**
  String get transferThroughAccount;

  /// Transfer Title
  ///
  /// In en, this message translates to:
  /// **'Transfer..'**
  String get transferTitle;

  /// Transfer To Another Account
  ///
  /// In en, this message translates to:
  /// **'Transfer To Another Account'**
  String get transferToAnotherAccount;

  /// Transfer To Another Customer Account
  ///
  /// In en, this message translates to:
  /// **'Transfer to another customer account'**
  String get transferToAnotherCustomerAccount;

  /// Transfer To Banks
  ///
  /// In en, this message translates to:
  /// **'Transfer to Banks'**
  String get transferToBanks;

  /// Transfer To Wallets
  ///
  /// In en, this message translates to:
  /// **'Transfer to Wallets'**
  String get transferToWallets;

  /// Transfers To Banks And Wallets
  ///
  /// In en, this message translates to:
  /// **'Transfers to Banks & Electronic Wallets'**
  String get transfersToBanksAndWallets;

  /// Unified Fast Transfers
  ///
  /// In en, this message translates to:
  /// **'Unified Fast Transfers'**
  String get unifiedFastTransfers;

  /// Update Application
  ///
  /// In en, this message translates to:
  /// **'Update Application'**
  String get updateApplication;

  /// Use Fingerprint For Login
  ///
  /// In en, this message translates to:
  /// **'Use Fingerprint for Login'**
  String get useFingerprintForLogin;

  /// Use Fingerprint To Confirm Transactions
  ///
  /// In en, this message translates to:
  /// **'Use Fingerprint to Confirm Transactions'**
  String get useFingerprintToConfirmTransactions;

  /// Username Placeholder
  ///
  /// In en, this message translates to:
  /// **'Enter Username'**
  String get usernamePlaceholder;

  /// Water
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// Water And Electricity Bills
  ///
  /// In en, this message translates to:
  /// **'Water & Electricity Bills'**
  String get waterAndElectricityBills;

  /// Water Bills
  ///
  /// In en, this message translates to:
  /// **'Water Bills'**
  String get waterBills;

  /// Websurfer Internet Cards
  ///
  /// In en, this message translates to:
  /// **'Websurfer Internet Cards'**
  String get websurferInternetCards;

  /// Welcome Message
  ///
  /// In en, this message translates to:
  /// **'Always Welcome'**
  String get welcomeMessage;

  /// Will Stop Point No
  ///
  /// In en, this message translates to:
  /// **'You will stop point NO'**
  String get willStopPointNo;

  /// Wire To Name
  ///
  /// In en, this message translates to:
  /// **'Wire to name'**
  String get wireToName;

  /// Withdraw Card Balance
  ///
  /// In en, this message translates to:
  /// **'Withdraw Balance from Card'**
  String get withdrawCardBalance;

  /// Withdraw Transfer Without Card A T M
  ///
  /// In en, this message translates to:
  /// **'Cardless Cash Withdrawal via ATM'**
  String get withdrawTransferWithoutCardATM;

  /// Write Your Email Address
  ///
  /// In en, this message translates to:
  /// **'Write Your Email Address'**
  String get writeYourEmailAddress;

  /// Y Balance
  ///
  /// In en, this message translates to:
  /// **'Y Balance'**
  String get yBalance;

  /// Y Fawri
  ///
  /// In en, this message translates to:
  /// **'Y-Fawri'**
  String get yFawri;

  /// Y Packages
  ///
  /// In en, this message translates to:
  /// **'Y Packages'**
  String get yPackages;

  /// Yemen
  ///
  /// In en, this message translates to:
  /// **'YEMEN'**
  String get yemen;

  /// Yemen Call Credit
  ///
  /// In en, this message translates to:
  /// **'Yemen Call Credit'**
  String get yemenCallCredit;

  /// Yemen Mobile
  ///
  /// In en, this message translates to:
  /// **'Yemen Mobile'**
  String get yemenMobile;

  /// Yemen Packages
  ///
  /// In en, this message translates to:
  /// **'Yemen Packages'**
  String get yemenPackages;

  /// Yemen Services
  ///
  /// In en, this message translates to:
  /// **'Yemen Services'**
  String get yemenServices;

  /// Yemen Wifi Service
  ///
  /// In en, this message translates to:
  /// **'Yemen Wi-Fi'**
  String get yemenWifiService;

  /// You Balance
  ///
  /// In en, this message translates to:
  /// **'YOU Balance'**
  String get youBalance;

  /// You Postpaid
  ///
  /// In en, this message translates to:
  /// **'YOU Postpaid'**
  String get youPostpaid;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
