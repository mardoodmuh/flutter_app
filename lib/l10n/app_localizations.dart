import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';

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
  static const List<Locale> supportedLocales = <Locale>[Locale('ar')];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'يابانيزي'**
  String get appTitle;

  /// No description provided for @navHiragana.
  ///
  /// In ar, this message translates to:
  /// **'الهيراغانا'**
  String get navHiragana;

  /// No description provided for @navKatakana.
  ///
  /// In ar, this message translates to:
  /// **'الكاتاكانا'**
  String get navKatakana;

  /// No description provided for @navKanji.
  ///
  /// In ar, this message translates to:
  /// **'الكانجي'**
  String get navKanji;

  /// No description provided for @navDictionary.
  ///
  /// In ar, this message translates to:
  /// **'القاموس'**
  String get navDictionary;

  /// No description provided for @navQuizzes.
  ///
  /// In ar, this message translates to:
  /// **'الاختبارات'**
  String get navQuizzes;

  /// No description provided for @loading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل...'**
  String get loading;

  /// No description provided for @errorLoading.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء تحميل البيانات: {error}'**
  String errorLoading(String error);

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالعربية أو اليابانية أو الروماجي'**
  String get searchHint;

  /// No description provided for @filterByMajor.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get filterByMajor;

  /// No description provided for @allMajors.
  ///
  /// In ar, this message translates to:
  /// **'كل التخصصات'**
  String get allMajors;

  /// No description provided for @noResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج'**
  String get noResults;

  /// No description provided for @quizStart.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الاختبار'**
  String get quizStart;

  /// No description provided for @quizScoreLabel.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة: {score} من {total}'**
  String quizScoreLabel(int score, int total);

  /// No description provided for @quizNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get quizNext;

  /// No description provided for @quizFinish.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء الاختبار'**
  String get quizFinish;

  /// No description provided for @quizFinished.
  ///
  /// In ar, this message translates to:
  /// **'انتهى الاختبار!'**
  String get quizFinished;

  /// No description provided for @quizCorrect.
  ///
  /// In ar, this message translates to:
  /// **'إجابة صحيحة!'**
  String get quizCorrect;

  /// No description provided for @quizWrong.
  ///
  /// In ar, this message translates to:
  /// **'إجابة خاطئة، الصحيح هو: {answer}'**
  String quizWrong(String answer);

  /// No description provided for @quizPickMeaning.
  ///
  /// In ar, this message translates to:
  /// **'ما معنى {character}؟'**
  String quizPickMeaning(String character);

  /// No description provided for @comingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get comingSoon;

  /// No description provided for @kanjiListTitle.
  ///
  /// In ar, this message translates to:
  /// **'قائمة الكانجي'**
  String get kanjiListTitle;

  /// No description provided for @jlptLevel.
  ///
  /// In ar, this message translates to:
  /// **'المستوى: {level}'**
  String jlptLevel(String level);

  /// No description provided for @chooseTrack.
  ///
  /// In ar, this message translates to:
  /// **'اختر مسار الاختبار'**
  String get chooseTrack;

  /// No description provided for @playAudio.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل النطق'**
  String get playAudio;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;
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
      <String>['ar'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
