// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'يابانيزي';

  @override
  String get navHiragana => 'الهيراغانا';

  @override
  String get navKatakana => 'الكاتاكانا';

  @override
  String get navKanji => 'الكانجي';

  @override
  String get navDictionary => 'القاموس';

  @override
  String get navQuizzes => 'الاختبارات';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String errorLoading(String error) {
    return 'حدث خطأ أثناء تحميل البيانات: $error';
  }

  @override
  String get searchHint => 'ابحث بالعربية أو اليابانية أو الروماجي';

  @override
  String get filterByMajor => 'التخصص';

  @override
  String get allMajors => 'كل التخصصات';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get quizStart => 'ابدأ الاختبار';

  @override
  String quizScoreLabel(int score, int total) {
    return 'النتيجة: $score من $total';
  }

  @override
  String get quizNext => 'التالي';

  @override
  String get quizFinish => 'إنهاء الاختبار';

  @override
  String get quizFinished => 'انتهى الاختبار!';

  @override
  String get quizCorrect => 'إجابة صحيحة!';

  @override
  String quizWrong(String answer) {
    return 'إجابة خاطئة، الصحيح هو: $answer';
  }

  @override
  String quizPickMeaning(String character) {
    return 'ما معنى $character؟';
  }

  @override
  String get comingSoon => 'قريباً';

  @override
  String get kanjiListTitle => 'قائمة الكانجي';

  @override
  String jlptLevel(String level) {
    return 'المستوى: $level';
  }

  @override
  String get chooseTrack => 'اختر مسار الاختبار';

  @override
  String get playAudio => 'تشغيل النطق';

  @override
  String get retry => 'إعادة المحاولة';
}
