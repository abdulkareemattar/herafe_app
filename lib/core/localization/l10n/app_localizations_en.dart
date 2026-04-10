// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Harafi';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get startNow => 'Start Now';

  @override
  String get onboardingTitle1 => 'Find the closest craftsman to you';

  @override
  String get onboardingDesc1 =>
      'Search for hundreds of craftsmen in your city with one click';

  @override
  String get onboardingTitle2 => 'Check reviews and previous work';

  @override
  String get onboardingDesc2 =>
      'Check the portfolio and customer feedback before making your decision';

  @override
  String get onboardingTitle3 => 'Order and track easily';

  @override
  String get onboardingDesc3 =>
      'Send your request and track its status moment by moment with an advanced tracking system';
}
