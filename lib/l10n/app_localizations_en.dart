// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get newsapp => 'News App';

  @override
  String get gotohome => 'Go to Home';

  @override
  String selectedCategory(Object name) {
    return ' $name';
  }

  @override
  String get theming => 'Theming';

  @override
  String get language => 'Language';

  @override
  String get home => 'Home';

  @override
  String get goodmorininghereissomenewsforyou =>
      'Goodmorining here is some news for you';

  @override
  String get category_general => 'General';

  @override
  String get category_business => 'Business';

  @override
  String get category_sports => 'Sports';

  @override
  String get category_health => 'Health';

  @override
  String get category_science => 'Science';

  @override
  String get category_technology => 'Technology';

  @override
  String get category_entertainment => 'Entertainment';

  @override
  String get toast => 'Please select a category first';

  @override
  String get searchnews => 'Search News';

  @override
  String get searchfornews => 'Search for news';
}
