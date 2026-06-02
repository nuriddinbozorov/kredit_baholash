import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  /// Application name
  ///
  /// In uz, this message translates to:
  /// **'Kredit Baholash'**
  String get appName;

  /// No description provided for @dashboard.
  ///
  /// In uz, this message translates to:
  /// **'Asosiy'**
  String get dashboard;

  /// No description provided for @clients.
  ///
  /// In uz, this message translates to:
  /// **'Mijozlar'**
  String get clients;

  /// No description provided for @history.
  ///
  /// In uz, this message translates to:
  /// **'Tarix'**
  String get history;

  /// No description provided for @reports.
  ///
  /// In uz, this message translates to:
  /// **'Hisobotlar'**
  String get reports;

  /// No description provided for @settings.
  ///
  /// In uz, this message translates to:
  /// **'Sozlamalar'**
  String get settings;

  /// No description provided for @newAssessment.
  ///
  /// In uz, this message translates to:
  /// **'Yangi baholash'**
  String get newAssessment;

  /// No description provided for @addClient.
  ///
  /// In uz, this message translates to:
  /// **'Mijoz qo\'shish'**
  String get addClient;

  /// No description provided for @save.
  ///
  /// In uz, this message translates to:
  /// **'Saqlash'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In uz, this message translates to:
  /// **'Bekor qilish'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In uz, this message translates to:
  /// **'O\'chirish'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In uz, this message translates to:
  /// **'Tahrirlash'**
  String get edit;

  /// No description provided for @back.
  ///
  /// In uz, this message translates to:
  /// **'Orqaga'**
  String get back;

  /// No description provided for @next.
  ///
  /// In uz, this message translates to:
  /// **'Keyingi'**
  String get next;

  /// No description provided for @assess.
  ///
  /// In uz, this message translates to:
  /// **'Baholash'**
  String get assess;

  /// No description provided for @home.
  ///
  /// In uz, this message translates to:
  /// **'Bosh sahifa'**
  String get home;

  /// No description provided for @riskLow.
  ///
  /// In uz, this message translates to:
  /// **'Past risk'**
  String get riskLow;

  /// No description provided for @riskMedium.
  ///
  /// In uz, this message translates to:
  /// **'O\'rtacha risk'**
  String get riskMedium;

  /// No description provided for @riskHigh.
  ///
  /// In uz, this message translates to:
  /// **'Yuqori risk'**
  String get riskHigh;

  /// No description provided for @decisionApprove.
  ///
  /// In uz, this message translates to:
  /// **'TASDIQLASH TAVSIYA ETILADI'**
  String get decisionApprove;

  /// No description provided for @decisionReview.
  ///
  /// In uz, this message translates to:
  /// **'QO\'LDA KO\'RIB CHIQISH'**
  String get decisionReview;

  /// No description provided for @decisionReject.
  ///
  /// In uz, this message translates to:
  /// **'RAD ETISH TAVSIYA ETILADI'**
  String get decisionReject;

  /// No description provided for @totalClients.
  ///
  /// In uz, this message translates to:
  /// **'Mijozlar'**
  String get totalClients;

  /// No description provided for @totalAssessments.
  ///
  /// In uz, this message translates to:
  /// **'Baholashlar'**
  String get totalAssessments;

  /// No description provided for @approved.
  ///
  /// In uz, this message translates to:
  /// **'Tasdiqlangan'**
  String get approved;

  /// No description provided for @rejected.
  ///
  /// In uz, this message translates to:
  /// **'Rad etilgan'**
  String get rejected;

  /// No description provided for @personalInfo.
  ///
  /// In uz, this message translates to:
  /// **'Shaxsiy ma\'lumotlar'**
  String get personalInfo;

  /// No description provided for @financialInfo.
  ///
  /// In uz, this message translates to:
  /// **'Moliyaviy ma\'lumotlar'**
  String get financialInfo;

  /// No description provided for @creditHistory.
  ///
  /// In uz, this message translates to:
  /// **'Kredit tarixi'**
  String get creditHistory;

  /// No description provided for @loanTerms.
  ///
  /// In uz, this message translates to:
  /// **'Kredit shartlari'**
  String get loanTerms;

  /// No description provided for @fullName.
  ///
  /// In uz, this message translates to:
  /// **'To\'liq ism'**
  String get fullName;

  /// No description provided for @birthDate.
  ///
  /// In uz, this message translates to:
  /// **'Tug\'ilgan sana'**
  String get birthDate;

  /// No description provided for @gender.
  ///
  /// In uz, this message translates to:
  /// **'Jinsi'**
  String get gender;

  /// No description provided for @maritalStatus.
  ///
  /// In uz, this message translates to:
  /// **'Oilaviy holat'**
  String get maritalStatus;

  /// No description provided for @dependents.
  ///
  /// In uz, this message translates to:
  /// **'Qaram bolalar soni'**
  String get dependents;

  /// No description provided for @education.
  ///
  /// In uz, this message translates to:
  /// **'Ta\'lim darajasi'**
  String get education;

  /// No description provided for @employmentStatus.
  ///
  /// In uz, this message translates to:
  /// **'Ish holati'**
  String get employmentStatus;

  /// No description provided for @employmentYears.
  ///
  /// In uz, this message translates to:
  /// **'Ish tajribasi (yil)'**
  String get employmentYears;

  /// No description provided for @region.
  ///
  /// In uz, this message translates to:
  /// **'Hudud'**
  String get region;

  /// No description provided for @phone.
  ///
  /// In uz, this message translates to:
  /// **'Telefon'**
  String get phone;

  /// No description provided for @monthlyIncome.
  ///
  /// In uz, this message translates to:
  /// **'Oylik daromad (so\'m)'**
  String get monthlyIncome;

  /// No description provided for @monthlyExpenses.
  ///
  /// In uz, this message translates to:
  /// **'Oylik xarajat (so\'m)'**
  String get monthlyExpenses;

  /// No description provided for @existingDebt.
  ///
  /// In uz, this message translates to:
  /// **'Mavjud qarz (so\'m)'**
  String get existingDebt;

  /// No description provided for @savings.
  ///
  /// In uz, this message translates to:
  /// **'Jamg\'arma (so\'m)'**
  String get savings;

  /// No description provided for @assetsValue.
  ///
  /// In uz, this message translates to:
  /// **'Mulk qiymati (so\'m)'**
  String get assetsValue;

  /// No description provided for @hasProperty.
  ///
  /// In uz, this message translates to:
  /// **'Ko\'chmas mulk bor'**
  String get hasProperty;

  /// No description provided for @hasCar.
  ///
  /// In uz, this message translates to:
  /// **'Avtomobil bor'**
  String get hasCar;

  /// No description provided for @previousLoans.
  ///
  /// In uz, this message translates to:
  /// **'Oldingi kreditlar soni'**
  String get previousLoans;

  /// No description provided for @defaults.
  ///
  /// In uz, this message translates to:
  /// **'To\'lovsizlik holatlari'**
  String get defaults;

  /// No description provided for @latePayments.
  ///
  /// In uz, this message translates to:
  /// **'Kechiktirilgan to\'lovlar'**
  String get latePayments;

  /// No description provided for @maxDelay.
  ///
  /// In uz, this message translates to:
  /// **'Maks. kechikish (kun)'**
  String get maxDelay;

  /// No description provided for @creditScore.
  ///
  /// In uz, this message translates to:
  /// **'Kredit reytingi (300–850)'**
  String get creditScore;

  /// No description provided for @totalCredit.
  ///
  /// In uz, this message translates to:
  /// **'Jami kredit (so\'m)'**
  String get totalCredit;

  /// No description provided for @oldestAccount.
  ///
  /// In uz, this message translates to:
  /// **'Eng eski hisob (yil)'**
  String get oldestAccount;

  /// No description provided for @loanAmount.
  ///
  /// In uz, this message translates to:
  /// **'Kredit summasi (so\'m)'**
  String get loanAmount;

  /// No description provided for @loanTerm.
  ///
  /// In uz, this message translates to:
  /// **'Muddat (oy)'**
  String get loanTerm;

  /// No description provided for @purpose.
  ///
  /// In uz, this message translates to:
  /// **'Maqsad'**
  String get purpose;

  /// No description provided for @interestRate.
  ///
  /// In uz, this message translates to:
  /// **'Foiz stavkasi (%)'**
  String get interestRate;

  /// No description provided for @riskLevel.
  ///
  /// In uz, this message translates to:
  /// **'Risk darajasi'**
  String get riskLevel;

  /// No description provided for @riskScore.
  ///
  /// In uz, this message translates to:
  /// **'Risk bali'**
  String get riskScore;

  /// No description provided for @confidence.
  ///
  /// In uz, this message translates to:
  /// **'Ishonch darajasi'**
  String get confidence;

  /// No description provided for @factorsTitle.
  ///
  /// In uz, this message translates to:
  /// **'Qarorga ta\'sir etgan omillar'**
  String get factorsTitle;

  /// No description provided for @recommendationsTitle.
  ///
  /// In uz, this message translates to:
  /// **'Tavsiyalar va choralar'**
  String get recommendationsTitle;

  /// No description provided for @modelStats.
  ///
  /// In uz, this message translates to:
  /// **'Model statistikasi'**
  String get modelStats;

  /// No description provided for @portfolio.
  ///
  /// In uz, this message translates to:
  /// **'Portfel analitika'**
  String get portfolio;

  /// No description provided for @metricsComparison.
  ///
  /// In uz, this message translates to:
  /// **'Metrikalar taqqoslash'**
  String get metricsComparison;

  /// No description provided for @riskThresholds.
  ///
  /// In uz, this message translates to:
  /// **'Risk chegaralari'**
  String get riskThresholds;

  /// No description provided for @defaultModel.
  ///
  /// In uz, this message translates to:
  /// **'Asosiy model'**
  String get defaultModel;

  /// No description provided for @language.
  ///
  /// In uz, this message translates to:
  /// **'Til'**
  String get language;

  /// No description provided for @aboutApp.
  ///
  /// In uz, this message translates to:
  /// **'Ilova haqida'**
  String get aboutApp;

  /// No description provided for @logout.
  ///
  /// In uz, this message translates to:
  /// **'Tizimdan chiqish'**
  String get logout;

  /// No description provided for @enterPin.
  ///
  /// In uz, this message translates to:
  /// **'PIN kodni kiriting'**
  String get enterPin;

  /// No description provided for @setupPin.
  ///
  /// In uz, this message translates to:
  /// **'PIN kod o\'rnating'**
  String get setupPin;

  /// No description provided for @confirmPin.
  ///
  /// In uz, this message translates to:
  /// **'PIN kodni tasdiqlang'**
  String get confirmPin;

  /// No description provided for @pinWrong.
  ///
  /// In uz, this message translates to:
  /// **'PIN noto\'g\'ri. Qayta urinib ko\'ring'**
  String get pinWrong;

  /// No description provided for @pdfReport.
  ///
  /// In uz, this message translates to:
  /// **'PDF hisobotni yuklab olish'**
  String get pdfReport;

  /// No description provided for @compareModels.
  ///
  /// In uz, this message translates to:
  /// **'Modellarni taqqoslash'**
  String get compareModels;

  /// No description provided for @modelComparison.
  ///
  /// In uz, this message translates to:
  /// **'Modellar taqqoslash'**
  String get modelComparison;

  /// No description provided for @noData.
  ///
  /// In uz, this message translates to:
  /// **'Ma\'lumotlar mavjud emas'**
  String get noData;

  /// No description provided for @noClients.
  ///
  /// In uz, this message translates to:
  /// **'Mijozlar yo\'q'**
  String get noClients;

  /// No description provided for @noHistory.
  ///
  /// In uz, this message translates to:
  /// **'Baholashlar mavjud emas'**
  String get noHistory;

  /// No description provided for @loading.
  ///
  /// In uz, this message translates to:
  /// **'Yuklanmoqda...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In uz, this message translates to:
  /// **'Xatolik'**
  String get error;

  /// No description provided for @assessmentTitle.
  ///
  /// In uz, this message translates to:
  /// **'Kredit baholash'**
  String get assessmentTitle;

  /// No description provided for @resultTitle.
  ///
  /// In uz, this message translates to:
  /// **'Baholash natijasi'**
  String get resultTitle;

  /// No description provided for @clientDetailsTitle.
  ///
  /// In uz, this message translates to:
  /// **'Mijoz ma\'lumotlari'**
  String get clientDetailsTitle;

  /// No description provided for @reportsTitle.
  ///
  /// In uz, this message translates to:
  /// **'Tahlil va hisobotlar'**
  String get reportsTitle;

  /// No description provided for @deleteConfirmTitle.
  ///
  /// In uz, this message translates to:
  /// **'O\'chirishni tasdiqlang'**
  String get deleteConfirmTitle;

  /// No description provided for @deleteConfirmMsg.
  ///
  /// In uz, this message translates to:
  /// **'Mijoz va unga bog\'liq barcha ma\'lumotlar o\'chiriladi.'**
  String get deleteConfirmMsg;

  /// No description provided for @confirmText.
  ///
  /// In uz, this message translates to:
  /// **'Tasdiqlash'**
  String get confirmText;

  /// No description provided for @recentAssessments.
  ///
  /// In uz, this message translates to:
  /// **'So\'nggi baholashlar'**
  String get recentAssessments;

  /// No description provided for @viewAll.
  ///
  /// In uz, this message translates to:
  /// **'Hammasi'**
  String get viewAll;

  /// No description provided for @quickActions.
  ///
  /// In uz, this message translates to:
  /// **'Tez amallar'**
  String get quickActions;

  /// No description provided for @riskDistribution.
  ///
  /// In uz, this message translates to:
  /// **'Risk taqsimoti'**
  String get riskDistribution;

  /// No description provided for @riskLowShort.
  ///
  /// In uz, this message translates to:
  /// **'Past risk'**
  String get riskLowShort;

  /// No description provided for @riskMediumShort.
  ///
  /// In uz, this message translates to:
  /// **'O\'rtacha'**
  String get riskMediumShort;

  /// No description provided for @riskHighShort.
  ///
  /// In uz, this message translates to:
  /// **'Yuqori risk'**
  String get riskHighShort;

  /// No description provided for @searchHint.
  ///
  /// In uz, this message translates to:
  /// **'Ism yoki telefon bo\'yicha qidirish...'**
  String get searchHint;

  /// No description provided for @notFound.
  ///
  /// In uz, this message translates to:
  /// **'Natija topilmadi'**
  String get notFound;

  /// No description provided for @newClient.
  ///
  /// In uz, this message translates to:
  /// **'Yangi mijoz'**
  String get newClient;

  /// No description provided for @editClient.
  ///
  /// In uz, this message translates to:
  /// **'Mijozni tahrirlash'**
  String get editClient;

  /// No description provided for @clientAge.
  ///
  /// In uz, this message translates to:
  /// **'{age} yosh'**
  String clientAge(int age);

  /// No description provided for @male.
  ///
  /// In uz, this message translates to:
  /// **'Erkak'**
  String get male;

  /// No description provided for @female.
  ///
  /// In uz, this message translates to:
  /// **'Ayol'**
  String get female;

  /// No description provided for @yes.
  ///
  /// In uz, this message translates to:
  /// **'Ha'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In uz, this message translates to:
  /// **'Yo\'q'**
  String get no;

  /// No description provided for @technicalInfo.
  ///
  /// In uz, this message translates to:
  /// **'Texnik ma\'lumot'**
  String get technicalInfo;

  /// No description provided for @riskScoreFull.
  ///
  /// In uz, this message translates to:
  /// **'Risk bali'**
  String get riskScoreFull;

  /// No description provided for @riskDate.
  ///
  /// In uz, this message translates to:
  /// **'Sanasi'**
  String get riskDate;

  /// No description provided for @riskModel.
  ///
  /// In uz, this message translates to:
  /// **'Model'**
  String get riskModel;

  /// No description provided for @ensemble.
  ///
  /// In uz, this message translates to:
  /// **'Ensemble natijasi'**
  String get ensemble;

  /// No description provided for @modelResults.
  ///
  /// In uz, this message translates to:
  /// **'Model natijalari'**
  String get modelResults;

  /// No description provided for @metricsTable.
  ///
  /// In uz, this message translates to:
  /// **'Metrikalar jadvali'**
  String get metricsTable;

  /// No description provided for @featureImportanceTitle.
  ///
  /// In uz, this message translates to:
  /// **'Feature Importance (RF)'**
  String get featureImportanceTitle;

  /// No description provided for @featureImportanceSubtitle.
  ///
  /// In uz, this message translates to:
  /// **'Qarorga eng ko\'p ta\'sir qiluvchi omillar'**
  String get featureImportanceSubtitle;

  /// No description provided for @riskTrend.
  ///
  /// In uz, this message translates to:
  /// **'Risk trend (vaqt bo\'yicha)'**
  String get riskTrend;

  /// No description provided for @riskDistributionCard.
  ///
  /// In uz, this message translates to:
  /// **'Risk taqsimoti'**
  String get riskDistributionCard;

  /// No description provided for @riskThresholdDesc.
  ///
  /// In uz, this message translates to:
  /// **'Past risk: 0 – {low} · O\'rtacha: {low} – {high} · Yuqori: {high} – 1.0'**
  String riskThresholdDesc(double low, double high);

  /// No description provided for @lowMediumBorder.
  ///
  /// In uz, this message translates to:
  /// **'Past/O\'rtacha chegarasi'**
  String get lowMediumBorder;

  /// No description provided for @mediumHighBorder.
  ///
  /// In uz, this message translates to:
  /// **'O\'rtacha/Yuqori chegarasi'**
  String get mediumHighBorder;

  /// No description provided for @dataManagement.
  ///
  /// In uz, this message translates to:
  /// **'Ma\'lumot boshqaruvi'**
  String get dataManagement;

  /// No description provided for @dataManagementDesc.
  ///
  /// In uz, this message translates to:
  /// **'Demo ma\'lumotlarni qayta yuklash (agar bazada mijozlar yo\'q bo\'lsa).'**
  String get dataManagementDesc;

  /// No description provided for @loadDemo.
  ///
  /// In uz, this message translates to:
  /// **'Demo ma\'lumot yuklash'**
  String get loadDemo;

  /// No description provided for @demoLoaded.
  ///
  /// In uz, this message translates to:
  /// **'Demo ma\'lumotlar yuklandi'**
  String get demoLoaded;

  /// No description provided for @appVersion.
  ///
  /// In uz, this message translates to:
  /// **'Versiya'**
  String get appVersion;

  /// No description provided for @appTechnology.
  ///
  /// In uz, this message translates to:
  /// **'Arxitektura'**
  String get appTechnology;

  /// No description provided for @appDataset.
  ///
  /// In uz, this message translates to:
  /// **'Dataset'**
  String get appDataset;

  /// No description provided for @appOffline.
  ///
  /// In uz, this message translates to:
  /// **'Oflayn rejim'**
  String get appOffline;

  /// No description provided for @fullyOffline.
  ///
  /// In uz, this message translates to:
  /// **'To\'liq oflayn'**
  String get fullyOffline;

  /// No description provided for @ensembleRecommended.
  ///
  /// In uz, this message translates to:
  /// **'Ensemble (Tavsiya)'**
  String get ensembleRecommended;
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
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
