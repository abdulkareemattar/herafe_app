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
/// import 'generated/app_localizations.dart';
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

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'حرفي'**
  String get appTitle;

  /// No description provided for @skip.
  ///
  /// In ar, this message translates to:
  /// **'تخطي'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @startNow.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ الآن'**
  String get startNow;

  /// No description provided for @onboardingTitle1.
  ///
  /// In ar, this message translates to:
  /// **'اوجد الحرفي الأقرب إليك'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن مئات الحرفيين في مدينتك بضغطة واحدة'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من التقييمات والأعمال'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In ar, this message translates to:
  /// **'اطلع على معرض الأعمال وآراء الزبائن قبل اتخاذ قرارك'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In ar, this message translates to:
  /// **'اطلب وتابع بكل سهولة'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In ar, this message translates to:
  /// **'أرسل طلبك وتابع حالته لحظة بلحظة مع نظام تتبع متطور يضمن لك الدقة والجودة'**
  String get onboardingDesc3;

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'مرحبا بك مجددا!'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجل دخولك للمتابعة واستكشاف أمهر الحرفيين.'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور'**
  String get passwordHint;

  /// No description provided for @loginButton.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginButton;

  /// No description provided for @noAccountQuestion.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب'**
  String get noAccountQuestion;

  /// No description provided for @registerNow.
  ///
  /// In ar, this message translates to:
  /// **'سجل الآن'**
  String get registerNow;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور'**
  String get forgotPassword;

  /// No description provided for @registerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'انضم إلينا الآن للوصول إلى أفضل الحرفيين في منطقتك.'**
  String get registerSubtitle;

  /// No description provided for @nameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get nameLabel;

  /// No description provided for @nameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسمك الكامل'**
  String get nameHint;

  /// No description provided for @phoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneLabel;

  /// No description provided for @phoneHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم هاتفك'**
  String get phoneHint;

  /// No description provided for @registerButton.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء الحساب'**
  String get registerButton;

  /// No description provided for @haveAccountQuestion.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل'**
  String get haveAccountQuestion;

  /// No description provided for @loginNow.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginNow;

  /// No description provided for @orContinueWith.
  ///
  /// In ar, this message translates to:
  /// **'أو المتابعة عبر'**
  String get orContinueWith;

  /// No description provided for @customerRole.
  ///
  /// In ar, this message translates to:
  /// **'عميل'**
  String get customerRole;

  /// No description provided for @craftsmanRole.
  ///
  /// In ar, this message translates to:
  /// **'حرفي'**
  String get craftsmanRole;

  /// No description provided for @selectRole.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الحساب'**
  String get selectRole;

  /// No description provided for @completeProfileTitle.
  ///
  /// In ar, this message translates to:
  /// **'إكمال الملف الشخصي'**
  String get completeProfileTitle;

  /// No description provided for @completeProfileSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء إكمال البيانات التالية لنتمكن من تقديم أفضل تجربة لك.'**
  String get completeProfileSubtitle;

  /// No description provided for @saveAndContinue.
  ///
  /// In ar, this message translates to:
  /// **'حفظ ومتابعة'**
  String get saveAndContinue;

  /// No description provided for @searchTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن حرفي'**
  String get searchTitle;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ما مهنة الحرفي الذي تبحث عنه؟'**
  String get searchHint;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In ar, this message translates to:
  /// **'البحث'**
  String get navSearch;

  /// No description provided for @navOrders.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get navOrders;

  /// No description provided for @navProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navProfile;

  /// No description provided for @navStats.
  ///
  /// In ar, this message translates to:
  /// **'الإحصائيات'**
  String get navStats;

  /// No description provided for @ordersTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get ordersTitle;

  /// No description provided for @noOrders.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد طلبات حالياً'**
  String get noOrders;

  /// No description provided for @noOrdersSub.
  ///
  /// In ar, this message translates to:
  /// **'بادر بطلب أمهر الحرفيين لحل مشاكلك'**
  String get noOrdersSub;

  /// No description provided for @craftsmanProfile.
  ///
  /// In ar, this message translates to:
  /// **'ملف الحرفي'**
  String get craftsmanProfile;

  /// No description provided for @bookNow.
  ///
  /// In ar, this message translates to:
  /// **'احجز الآن'**
  String get bookNow;

  /// No description provided for @reviews.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get reviews;

  /// No description provided for @completedJobs.
  ///
  /// In ar, this message translates to:
  /// **'الأعمال المنجزة'**
  String get completedJobs;

  /// No description provided for @validationRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get validationRequired;

  /// No description provided for @welcomeMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً،'**
  String get welcomeMessage;

  /// No description provided for @exploreBestCraftsmen.
  ///
  /// In ar, this message translates to:
  /// **'استكشف أفضل الحرفيين اليوم'**
  String get exploreBestCraftsmen;

  /// No description provided for @searchCraftsmanOrSpecialty.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن حرفي أو تخصص...'**
  String get searchCraftsmanOrSpecialty;

  /// No description provided for @all.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get all;

  /// No description provided for @errorLoadingCrafts.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تحميل الحرف'**
  String get errorLoadingCrafts;

  /// No description provided for @allCities.
  ///
  /// In ar, this message translates to:
  /// **'كل المدن'**
  String get allCities;

  /// No description provided for @topCraftsmen.
  ///
  /// In ar, this message translates to:
  /// **'أبرز الحرفيين'**
  String get topCraftsmen;

  /// No description provided for @viewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// No description provided for @noMatchingCraftsmen.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد حرفيين مطابقين'**
  String get noMatchingCraftsmen;

  /// No description provided for @availableNow.
  ///
  /// In ar, this message translates to:
  /// **'متاح الآن'**
  String get availableNow;

  /// No description provided for @craftsman.
  ///
  /// In ar, this message translates to:
  /// **'حرفي'**
  String get craftsman;

  /// No description provided for @startsFrom.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ من'**
  String get startsFrom;

  /// No description provided for @riyal.
  ///
  /// In ar, this message translates to:
  /// **'ريال'**
  String get riyal;

  /// No description provided for @errorLoadingData.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تحميل البيانات'**
  String get errorLoadingData;

  /// No description provided for @guest.
  ///
  /// In ar, this message translates to:
  /// **'ضيف'**
  String get guest;

  /// No description provided for @notificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @noNotifications.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات'**
  String get noNotifications;

  /// No description provided for @noNotificationsSub.
  ///
  /// In ar, this message translates to:
  /// **'يبدو أنه لا توجد لديك أي إشعارات حالياً.'**
  String get noNotificationsSub;

  /// No description provided for @markAllAsRead.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل كمقروء'**
  String get markAllAsRead;

  /// No description provided for @noMoreOldNotifications.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد المزيد من الإشعارات السابقة'**
  String get noMoreOldNotifications;

  /// No description provided for @errorLoadingNotifications.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تحميل الإشعارات'**
  String get errorLoadingNotifications;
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
