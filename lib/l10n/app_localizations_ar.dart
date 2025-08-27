// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get newsapp => 'تطبيق الاخبار';

  @override
  String get gotohome => 'الذهاب للصفحة الرئيسية';

  @override
  String selectedCategory(Object name) {
    return ' $name';
  }

  @override
  String get theming => 'الوضع الداكن';

  @override
  String get language => 'اللغة';

  @override
  String get home => 'الصفحة الرئيسية';

  @override
  String get goodmorininghereissomenewsforyou =>
      'صباح الخير هنا لديك بعض الاخبار لك';

  @override
  String get category_general => 'عام';

  @override
  String get category_business => 'تجارة';

  @override
  String get category_sports => 'رياضة';

  @override
  String get category_health => 'صحة';

  @override
  String get category_science => 'علوم';

  @override
  String get category_technology => 'تكنولوجيا';

  @override
  String get category_entertainment => 'ترفيه';

  @override
  String get toast => 'يرجى اختيار القسم اولا';

  @override
  String get searchnews => 'صفحه البحث';

  @override
  String get searchfornews => 'ابحث عن الاخبار';
}
