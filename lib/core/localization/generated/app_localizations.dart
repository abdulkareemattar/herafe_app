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
  /// **'ليرة سورية'**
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

  /// No description provided for @craftsmanProfileDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل العمل كحرفي'**
  String get craftsmanProfileDetails;

  /// No description provided for @craftsmanProfileSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يرجى ملء تفاصيل مهنتك لكي يسهل على العملاء إيجادك.'**
  String get craftsmanProfileSubtitle;

  /// No description provided for @selectCraft.
  ///
  /// In ar, this message translates to:
  /// **'اختر الحرفة'**
  String get selectCraft;

  /// No description provided for @selectMainProfession.
  ///
  /// In ar, this message translates to:
  /// **'اختر مهنتك الأساسية'**
  String get selectMainProfession;

  /// No description provided for @city.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get city;

  /// No description provided for @cityHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: حلب'**
  String get cityHint;

  /// No description provided for @yearsOfExperience.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة'**
  String get yearsOfExperience;

  /// No description provided for @priceStartsFrom.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ السعر من (ل.س)'**
  String get priceStartsFrom;

  /// No description provided for @priceHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: 50'**
  String get priceHint;

  /// No description provided for @bio.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عنك (السيرة الذاتية)'**
  String get bio;

  /// No description provided for @bioHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب تفاصيل عن خبراتك وخدماتك...'**
  String get bioHint;

  /// No description provided for @bioRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى كتابة نبذة عنك'**
  String get bioRequired;

  /// No description provided for @bioTooShort.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن لا يقل عن 10 أحرف'**
  String get bioTooShort;

  /// No description provided for @bioTooLong.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن لا يتجاوز 500 حرف'**
  String get bioTooLong;

  /// No description provided for @previousWork.
  ///
  /// In ar, this message translates to:
  /// **'أعمال سابقة (اختياري)'**
  String get previousWork;

  /// No description provided for @previousWorkSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'قم بإضافة صور لبعض أعمالك لتعزيز فرص اختيارك.'**
  String get previousWorkSubtitle;

  /// No description provided for @selectCraftError.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء اختيار المهنة (الحرفة)'**
  String get selectCraftError;

  /// No description provided for @validPriceError.
  ///
  /// In ar, this message translates to:
  /// **'السعر غير صالح'**
  String get validPriceError;

  /// No description provided for @invalidValue.
  ///
  /// In ar, this message translates to:
  /// **'غير صالح'**
  String get invalidValue;

  /// No description provided for @cancelOrderBtn.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelOrderBtn;

  /// No description provided for @statusPending.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار الموافقة'**
  String get statusPending;

  /// No description provided for @statusAccepted.
  ///
  /// In ar, this message translates to:
  /// **'تم القبول'**
  String get statusAccepted;

  /// No description provided for @statusInProgress.
  ///
  /// In ar, this message translates to:
  /// **'قيد التنفيذ'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتمل'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغى'**
  String get statusCancelled;

  /// No description provided for @statusRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get statusRejected;

  /// No description provided for @verifyUnverified.
  ///
  /// In ar, this message translates to:
  /// **'غير موثق'**
  String get verifyUnverified;

  /// No description provided for @verifyPending.
  ///
  /// In ar, this message translates to:
  /// **'قيد المراجعة'**
  String get verifyPending;

  /// No description provided for @verifyVerified.
  ///
  /// In ar, this message translates to:
  /// **'موثق'**
  String get verifyVerified;

  /// No description provided for @verifyRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get verifyRejected;

  /// No description provided for @filterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get filterAll;

  /// No description provided for @filterActive.
  ///
  /// In ar, this message translates to:
  /// **'نشطة'**
  String get filterActive;

  /// No description provided for @filterCompleted.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get filterCompleted;

  /// No description provided for @filterCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغية'**
  String get filterCancelled;

  /// No description provided for @emailConfTitle.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من بريدك الإلكتروني'**
  String get emailConfTitle;

  /// No description provided for @emailConfSent.
  ///
  /// In ar, this message translates to:
  /// **'لقد قمنا بإرسال رابط تأكيد إلى بريدك الإلكتروني:'**
  String get emailConfSent;

  /// No description provided for @emailConfClick.
  ///
  /// In ar, this message translates to:
  /// **'الرجاء الضغط على الرابط لتفعيل حسابك.'**
  String get emailConfClick;

  /// No description provided for @emailConfCheckBtn.
  ///
  /// In ar, this message translates to:
  /// **'تحققت من بريدي'**
  String get emailConfCheckBtn;

  /// No description provided for @emailConfResendBtn.
  ///
  /// In ar, this message translates to:
  /// **'أعد إرسال الرابط'**
  String get emailConfResendBtn;

  /// No description provided for @forgotPassTitle.
  ///
  /// In ar, this message translates to:
  /// **'استعادة كلمة المرور'**
  String get forgotPassTitle;

  /// No description provided for @forgotPassEmailReq.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني مطلوب'**
  String get forgotPassEmailReq;

  /// No description provided for @forgotPassEmailInvalid.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال بريد إلكتروني صالح'**
  String get forgotPassEmailInvalid;

  /// No description provided for @forgotPassSendBtn.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رابط الاستعادة'**
  String get forgotPassSendBtn;

  /// No description provided for @forgotPassSubTitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني وسنرسل لك رابطاً لاستعادة كلمة المرور.'**
  String get forgotPassSubTitle;

  /// No description provided for @emptyOrdersText.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات هنا'**
  String get emptyOrdersText;

  /// No description provided for @errorLoadOrders.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في تحميل الطلبات'**
  String get errorLoadOrders;

  /// No description provided for @orderDetailsBtn.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get orderDetailsBtn;

  /// No description provided for @emailConfirmedSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تأكيد البريد الإلكتروني بنجاح!'**
  String get emailConfirmedSuccess;

  /// No description provided for @emailResentSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم إعادة إرسال الرابط.'**
  String get emailResentSuccess;

  /// No description provided for @craftsmanDetailsTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الحرفي'**
  String get craftsmanDetailsTitle;

  /// No description provided for @errorLoadingDataWithErr.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ في تحميل البيانات\n{error}'**
  String errorLoadingDataWithErr(String error);

  /// No description provided for @retryBtn.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retryBtn;

  /// No description provided for @unknownFullName.
  ///
  /// In ar, this message translates to:
  /// **'غير معروف'**
  String get unknownFullName;

  /// No description provided for @unspecifiedCity.
  ///
  /// In ar, this message translates to:
  /// **'غير محدد'**
  String get unspecifiedCity;

  /// No description provided for @craftsmanNotFound.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على الحرفي.'**
  String get craftsmanNotFound;

  /// No description provided for @aboutMeTitle.
  ///
  /// In ar, this message translates to:
  /// **'نبذة عني'**
  String get aboutMeTitle;

  /// No description provided for @noBioYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نبذة عن الحرفي بعد.'**
  String get noBioYet;

  /// No description provided for @callBtn.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get callBtn;

  /// No description provided for @requestServiceBtn.
  ///
  /// In ar, this message translates to:
  /// **'طلب خدمة'**
  String get requestServiceBtn;

  /// No description provided for @reviewsCount.
  ///
  /// In ar, this message translates to:
  /// **'{rating} ({count} تقييم)'**
  String reviewsCount(String rating, int count);

  /// No description provided for @portfolioTitle.
  ///
  /// In ar, this message translates to:
  /// **'معرض الأعمال'**
  String get portfolioTitle;

  /// No description provided for @errorLoadingPortfolio.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تحميل الأعمال'**
  String get errorLoadingPortfolio;

  /// No description provided for @noPortfolioYet.
  ///
  /// In ar, this message translates to:
  /// **'لم يقم الحرفي بإضافة أعمال بعد.'**
  String get noPortfolioYet;

  /// No description provided for @untitledPortfolioItem.
  ///
  /// In ar, this message translates to:
  /// **'بدون عنوان'**
  String get untitledPortfolioItem;

  /// No description provided for @errorLoadingReviews.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في تحميل التقييمات'**
  String get errorLoadingReviews;

  /// No description provided for @reviewsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get reviewsTitle;

  /// No description provided for @noReviewsYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات بعد.'**
  String get noReviewsYet;

  /// No description provided for @newOrderTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب خدمة جديد'**
  String get newOrderTitle;

  /// No description provided for @submitOrderBtn.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get submitOrderBtn;

  /// No description provided for @selectedCraftsman.
  ///
  /// In ar, this message translates to:
  /// **'الحرفي المختار'**
  String get selectedCraftsman;

  /// No description provided for @defaultCraftsmanName.
  ///
  /// In ar, this message translates to:
  /// **'حرفي'**
  String get defaultCraftsmanName;

  /// No description provided for @orderTitleLabel.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الطلب'**
  String get orderTitleLabel;

  /// No description provided for @titleInputLabel.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get titleInputLabel;

  /// No description provided for @titleInputHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: إصلاح كذا وكذا'**
  String get titleInputHint;

  /// No description provided for @validationTooShort.
  ///
  /// In ar, this message translates to:
  /// **'قصير جداً'**
  String get validationTooShort;

  /// No description provided for @validationTooLong.
  ///
  /// In ar, this message translates to:
  /// **'طويل جداً'**
  String get validationTooLong;

  /// No description provided for @issueDescriptionTitle.
  ///
  /// In ar, this message translates to:
  /// **'وصف المشكلة'**
  String get issueDescriptionTitle;

  /// No description provided for @descInputLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get descInputLabel;

  /// No description provided for @descInputHint.
  ///
  /// In ar, this message translates to:
  /// **'يرجى شرح التفاصيل لمساعدة الحرفي...'**
  String get descInputHint;

  /// No description provided for @validationWriteDetails.
  ///
  /// In ar, this message translates to:
  /// **'يرجى كتابة التفاصيل'**
  String get validationWriteDetails;

  /// No description provided for @serviceTypeTitle.
  ///
  /// In ar, this message translates to:
  /// **'نوع الخدمة المطلوبة'**
  String get serviceTypeTitle;

  /// No description provided for @selectServiceType.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الخدمة'**
  String get selectServiceType;

  /// No description provided for @additionalNotesTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات إضافية'**
  String get additionalNotesTitle;

  /// No description provided for @notesInputLabel.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات'**
  String get notesInputLabel;

  /// No description provided for @notesInputHint.
  ///
  /// In ar, this message translates to:
  /// **'أي تفاصيل أخرى تود إضافتها (اختياري)...'**
  String get notesInputHint;

  /// No description provided for @orderDisclaimer.
  ///
  /// In ar, this message translates to:
  /// **'سيتم إرسال هذا الطلب إلى الحرفي مباشرة، سيقوم الحرفي بمراجعة الطلب والتواصل معك لتأكيد الموعد أو طلب تفاصيل إضافية.'**
  String get orderDisclaimer;

  /// No description provided for @rateCraftsmanTitle.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الحرفي'**
  String get rateCraftsmanTitle;

  /// No description provided for @howWasExperience.
  ///
  /// In ar, this message translates to:
  /// **'كيف كانت تجربتك؟'**
  String get howWasExperience;

  /// No description provided for @ratingHelpsOthers.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك يساعد الآخرين في اختيار الحرفي الأفضل'**
  String get ratingHelpsOthers;

  /// No description provided for @yourCommentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعليقك'**
  String get yourCommentTitle;

  /// No description provided for @commentInputLabel.
  ///
  /// In ar, this message translates to:
  /// **'التعليق'**
  String get commentInputLabel;

  /// No description provided for @commentInputHint.
  ///
  /// In ar, this message translates to:
  /// **'أخبرنا المزيد عن جودة العمل، المواعيد، والتعامل...'**
  String get commentInputHint;

  /// No description provided for @validationWriteComment.
  ///
  /// In ar, this message translates to:
  /// **'يرجى كتابة تعليق'**
  String get validationWriteComment;

  /// No description provided for @submitReviewBtn.
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get submitReviewBtn;

  /// No description provided for @cityLabel.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get cityLabel;

  /// No description provided for @filtersTitle.
  ///
  /// In ar, this message translates to:
  /// **'الفلاتر'**
  String get filtersTitle;

  /// No description provided for @specialtyLabel.
  ///
  /// In ar, this message translates to:
  /// **'التخصص'**
  String get specialtyLabel;

  /// No description provided for @errorText.
  ///
  /// In ar, this message translates to:
  /// **'خطأ'**
  String get errorText;

  /// No description provided for @ratingLabel.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get ratingLabel;

  /// No description provided for @earningsLabel.
  ///
  /// In ar, this message translates to:
  /// **'الأرباح'**
  String get earningsLabel;

  /// No description provided for @dateLabel.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get dateLabel;

  /// No description provided for @chatBtn.
  ///
  /// In ar, this message translates to:
  /// **'محادثة'**
  String get chatBtn;

  /// No description provided for @addNotesForCustomer.
  ///
  /// In ar, this message translates to:
  /// **'أضف ملاحظاتك للزبون...'**
  String get addNotesForCustomer;

  /// No description provided for @scheduledDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ المجدول'**
  String get scheduledDate;

  /// No description provided for @orderAttachments.
  ///
  /// In ar, this message translates to:
  /// **'صور مرفقة بالطلب'**
  String get orderAttachments;

  /// No description provided for @orderDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get orderDetails;

  /// No description provided for @endWork.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء العمل'**
  String get endWork;

  /// No description provided for @notSpecified.
  ///
  /// In ar, this message translates to:
  /// **'غير محدد'**
  String get notSpecified;

  /// No description provided for @urgent.
  ///
  /// In ar, this message translates to:
  /// **'عاجل'**
  String get urgent;

  /// No description provided for @customerRating.
  ///
  /// In ar, this message translates to:
  /// **'{rating} تقييم العميل'**
  String customerRating(Object rating);

  /// No description provided for @acceptOrder.
  ///
  /// In ar, this message translates to:
  /// **'قبول الطلب'**
  String get acceptOrder;

  /// No description provided for @startWork.
  ///
  /// In ar, this message translates to:
  /// **'بدء العمل'**
  String get startWork;

  /// No description provided for @addImage.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صورة'**
  String get addImage;

  /// No description provided for @serviceRequest.
  ///
  /// In ar, this message translates to:
  /// **'طلب خدمة'**
  String get serviceRequest;

  /// No description provided for @preferredTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت المفضل'**
  String get preferredTime;

  /// No description provided for @offerDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل عرضك للعميل'**
  String get offerDetails;

  /// No description provided for @suggestedPriceInRiyal.
  ///
  /// In ar, this message translates to:
  /// **'السعر المقترح (ل.س)'**
  String get suggestedPriceInRiyal;

  /// No description provided for @statusUpdate.
  ///
  /// In ar, this message translates to:
  /// **'تحديث حالة الطلب'**
  String get statusUpdate;

  /// No description provided for @nameMinLengthError.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يكون الاسم 3 أحرف على الأقل'**
  String get nameMinLengthError;

  /// No description provided for @weakPasswordError.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تحتوي على حرف كبير، أرقام ورموز'**
  String get weakPasswordError;

  /// No description provided for @invalidPhoneError.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يكون رقم الهاتف سوري ويبدأ بـ 09 (10 أرقام)'**
  String get invalidPhoneError;

  /// No description provided for @invalidEmailError.
  ///
  /// In ar, this message translates to:
  /// **'صيغة البريد الإلكتروني غير صحيحة'**
  String get invalidEmailError;

  /// No description provided for @passwordMinLengthError.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور يجب أن تكون 6 أحرف على الأقل'**
  String get passwordMinLengthError;

  /// No description provided for @failedToLoadCities.
  ///
  /// In ar, this message translates to:
  /// **'فشل تحميل المدن'**
  String get failedToLoadCities;

  /// No description provided for @statsWelcomeCraftsman.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك يا معلم {name} 👋'**
  String statsWelcomeCraftsman(String name);

  /// No description provided for @statsOnlineAvailable.
  ///
  /// In ar, this message translates to:
  /// **'متصل ومتاح للعمل'**
  String get statsOnlineAvailable;

  /// No description provided for @statsOffline.
  ///
  /// In ar, this message translates to:
  /// **'غير متاح حالياً'**
  String get statsOffline;

  /// No description provided for @statsFilterCurrentMonth.
  ///
  /// In ar, this message translates to:
  /// **'هذا الشهر'**
  String get statsFilterCurrentMonth;

  /// No description provided for @statsFilterLastThreeMonths.
  ///
  /// In ar, this message translates to:
  /// **'آخر 3 أشهر'**
  String get statsFilterLastThreeMonths;

  /// No description provided for @statsFilterYearly.
  ///
  /// In ar, this message translates to:
  /// **'السنة'**
  String get statsFilterYearly;

  /// No description provided for @statsFinancialOverviewCurrentMonth.
  ///
  /// In ar, this message translates to:
  /// **'✨ نظرة مالية (الشهر الحالي)'**
  String get statsFinancialOverviewCurrentMonth;

  /// No description provided for @statsTotalEarnings.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الأرباح'**
  String get statsTotalEarnings;

  /// No description provided for @statsGrowthUpComparedToLastMonth.
  ///
  /// In ar, this message translates to:
  /// **'+{percentage}% مقارنة بالشهر الماضي'**
  String statsGrowthUpComparedToLastMonth(double percentage);

  /// No description provided for @statsGrowthDownComparedToLastMonth.
  ///
  /// In ar, this message translates to:
  /// **'-{percentage}% مقارنة بالشهر الماضي'**
  String statsGrowthDownComparedToLastMonth(double percentage);

  /// No description provided for @statsWorkPerformance.
  ///
  /// In ar, this message translates to:
  /// **'📊 أداء العمل'**
  String get statsWorkPerformance;

  /// No description provided for @statsCompletionRate.
  ///
  /// In ar, this message translates to:
  /// **'🎯 معدل الإكمال'**
  String get statsCompletionRate;

  /// No description provided for @statsCustomerRetention.
  ///
  /// In ar, this message translates to:
  /// **'🔄 ولاء الزبائن'**
  String get statsCustomerRetention;

  /// No description provided for @statsRepeatCustomersHint.
  ///
  /// In ar, this message translates to:
  /// **'من زبائنك عادوا مجدداً'**
  String get statsRepeatCustomersHint;

  /// No description provided for @statsProjectedRevenueSoon.
  ///
  /// In ar, this message translates to:
  /// **'⏳ أرباح متوقعة قريباً'**
  String get statsProjectedRevenueSoon;

  /// No description provided for @statsProjectedRevenueHint.
  ///
  /// In ar, this message translates to:
  /// **'من الطلبات المقبولة وقيد التنفيذ'**
  String get statsProjectedRevenueHint;

  /// No description provided for @statsOverallRating.
  ///
  /// In ar, this message translates to:
  /// **'⭐ التقييم العام'**
  String get statsOverallRating;

  /// No description provided for @statsBasedOnReviews.
  ///
  /// In ar, this message translates to:
  /// **'({count} تقييم)'**
  String statsBasedOnReviews(int count);

  /// No description provided for @statsPeakWork.
  ///
  /// In ar, this message translates to:
  /// **'🔥 ذروة العمل'**
  String get statsPeakWork;

  /// No description provided for @statsPeakWorkDescription.
  ///
  /// In ar, this message translates to:
  /// **'أكثر الأيام التي تتلقى فيها طلبات هي:'**
  String get statsPeakWorkDescription;

  /// No description provided for @statsPeakWorkAdvice.
  ///
  /// In ar, this message translates to:
  /// **'{days} — (نصيحة: كن متاحاً فيها)'**
  String statsPeakWorkAdvice(String days);

  /// No description provided for @statsNoPeakDaysYet.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات كافية لاكتشاف أيام الذروة بعد.'**
  String get statsNoPeakDaysYet;

  /// No description provided for @statsAnalyticsLoadError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل لوحة الإحصائيات حالياً.'**
  String get statsAnalyticsLoadError;

  /// No description provided for @statsRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get statsRetry;

  /// No description provided for @statsAchievementTitle.
  ///
  /// In ar, this message translates to:
  /// **'أداء ممتاز! 🚀'**
  String get statsAchievementTitle;

  /// No description provided for @statsAchievementSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'معدل الإكمال لديك مرتفع هذا الشهر، استمر بهذا الأداء الرائع.'**
  String get statsAchievementSubtitle;

  /// No description provided for @profileEditProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get profileEditProfile;

  /// No description provided for @profileSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get profileSave;

  /// No description provided for @profileLoadError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل بيانات الحساب'**
  String get profileLoadError;

  /// No description provided for @profileChangeAvatar.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الصورة الشخصية'**
  String get profileChangeAvatar;

  /// No description provided for @profilePhoneHint.
  ///
  /// In ar, this message translates to:
  /// **'للتواصل مع الحرفيين'**
  String get profilePhoneHint;

  /// No description provided for @profileWhatsappLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الواتساب'**
  String get profileWhatsappLabel;

  /// No description provided for @profileInvalidWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'صيغة الواتساب غير صحيحة (09 أو +963)'**
  String get profileInvalidWhatsapp;

  /// No description provided for @profileWhatsappHint.
  ///
  /// In ar, this message translates to:
  /// **'سيتم استخدامه للتواصل مع الحرفيين'**
  String get profileWhatsappHint;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب نهائياً'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteWarning.
  ///
  /// In ar, this message translates to:
  /// **'تحذير: هذا الإجراء لا يمكن التراجع عنه'**
  String get profileDeleteWarning;

  /// No description provided for @profileChooseCamera.
  ///
  /// In ar, this message translates to:
  /// **'التقاط صورة بالكاميرا'**
  String get profileChooseCamera;

  /// No description provided for @profileChooseGallery.
  ///
  /// In ar, this message translates to:
  /// **'اختيار صورة من المعرض'**
  String get profileChooseGallery;

  /// No description provided for @profileDeleteKeyword.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get profileDeleteKeyword;

  /// No description provided for @profileDeleteDialogMessage.
  ///
  /// In ar, this message translates to:
  /// **'للتأكيد اكتب كلمة \"{keyword}\"'**
  String profileDeleteDialogMessage(String keyword);

  /// No description provided for @profileCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get profileCancel;

  /// No description provided for @profileDeleteAction.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get profileDeleteAction;

  /// No description provided for @profileAvatarUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الصورة الشخصية'**
  String get profileAvatarUpdated;

  /// No description provided for @profileSavedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ البيانات بنجاح'**
  String get profileSavedSuccessfully;

  /// No description provided for @profileDeleteKeywordMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمة التأكيد غير صحيحة'**
  String get profileDeleteKeywordMismatch;

  /// No description provided for @profileAccountDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف الحساب وتسجيل الخروج'**
  String get profileAccountDeleted;

  /// No description provided for @profileCraftInfoTitle.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الحرفة'**
  String get profileCraftInfoTitle;

  /// No description provided for @profileBioMax.
  ///
  /// In ar, this message translates to:
  /// **'النبذة يجب أن لا تتجاوز 200 حرف'**
  String get profileBioMax;

  /// No description provided for @profileCraftRequired.
  ///
  /// In ar, this message translates to:
  /// **'يرجى اختيار الحرفة'**
  String get profileCraftRequired;

  /// No description provided for @profileYearsSuffix.
  ///
  /// In ar, this message translates to:
  /// **'سنة'**
  String get profileYearsSuffix;

  /// No description provided for @profileAvailabilitySectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'حالة الإتاحة'**
  String get profileAvailabilitySectionTitle;

  /// No description provided for @profileAvailabilityAvailable.
  ///
  /// In ar, this message translates to:
  /// **'متاح للعمل الآن'**
  String get profileAvailabilityAvailable;

  /// No description provided for @profileAvailabilityUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'غير متاح حالياً'**
  String get profileAvailabilityUnavailable;

  /// No description provided for @profileAvailabilityHintAvailable.
  ///
  /// In ar, this message translates to:
  /// **'سيظهر اسمك في نتائج البحث'**
  String get profileAvailabilityHintAvailable;

  /// No description provided for @profileAvailabilityHintUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'لن يظهر اسمك في نتائج البحث حالياً'**
  String get profileAvailabilityHintUnavailable;

  /// No description provided for @profileYearsInvalid.
  ///
  /// In ar, this message translates to:
  /// **'سنوات الخبرة يجب أن تكون رقماً موجباً'**
  String get profileYearsInvalid;

  /// No description provided for @profilePriceInvalid.
  ///
  /// In ar, this message translates to:
  /// **'السعر يجب أن يكون أكبر من صفر'**
  String get profilePriceInvalid;

  /// No description provided for @profileMenuEditProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get profileMenuEditProfile;

  /// No description provided for @profileMenuNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get profileMenuNotifications;

  /// No description provided for @profileMenuFavoriteCraftsmen.
  ///
  /// In ar, this message translates to:
  /// **'الحرفيون المفضلون'**
  String get profileMenuFavoriteCraftsmen;

  /// No description provided for @profileComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'هذه الميزة ستتوفر قريباً'**
  String get profileComingSoon;

  /// No description provided for @profileMenuOrdersHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل طلباتي'**
  String get profileMenuOrdersHistory;

  /// No description provided for @profileMenuAboutApp.
  ///
  /// In ar, this message translates to:
  /// **'عن التطبيق'**
  String get profileMenuAboutApp;

  /// No description provided for @profileMemberSince.
  ///
  /// In ar, this message translates to:
  /// **'عضو منذ {monthYear}'**
  String profileMemberSince(String monthYear);

  /// No description provided for @profileLogoutTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get profileLogoutTitle;

  /// No description provided for @profileLogoutMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد تسجيل الخروج من حسابك؟'**
  String get profileLogoutMessage;

  /// No description provided for @profileConfirmLogout.
  ///
  /// In ar, this message translates to:
  /// **'نعم، خروج'**
  String get profileConfirmLogout;

  /// No description provided for @profileCopyright.
  ///
  /// In ar, this message translates to:
  /// **'جميع الحقوق محفوظة © 2025'**
  String get profileCopyright;

  /// No description provided for @profileStatsTotalOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلب كلي'**
  String get profileStatsTotalOrders;

  /// No description provided for @profileStatsCompletedOrders.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get profileStatsCompletedOrders;

  /// No description provided for @profileStatsMyReviews.
  ///
  /// In ar, this message translates to:
  /// **'تقييماتي'**
  String get profileStatsMyReviews;

  /// No description provided for @profileLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get profileLogout;

  /// No description provided for @profileAvailabilityUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث حالة الإتاحة'**
  String get profileAvailabilityUpdated;

  /// No description provided for @profilePortfolioTitle.
  ///
  /// In ar, this message translates to:
  /// **'أعمالي السابقة'**
  String get profilePortfolioTitle;

  /// No description provided for @profileAddLabel.
  ///
  /// In ar, this message translates to:
  /// **'إضافة +'**
  String get profileAddLabel;

  /// No description provided for @profileMenuManagePortfolio.
  ///
  /// In ar, this message translates to:
  /// **'إدارة أعمالي'**
  String get profileMenuManagePortfolio;

  /// No description provided for @profilePortfolioManageHint.
  ///
  /// In ar, this message translates to:
  /// **'أضف صور أعمالك مع وصف مختصر، واستعرضها أو احذفها متى شئت.'**
  String get profilePortfolioManageHint;

  /// No description provided for @profilePortfolioDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'أضف وصفاً مختصراً للعمل (اختياري)'**
  String get profilePortfolioDescriptionHint;

  /// No description provided for @profilePortfolioDeleteConfirmTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف صورة من أعمالي؟'**
  String get profilePortfolioDeleteConfirmTitle;

  /// No description provided for @profilePortfolioDeleteConfirmMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف الصورة نهائياً من معرض أعمالك.'**
  String get profilePortfolioDeleteConfirmMessage;

  /// No description provided for @profilePortfolioAdded.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة العمل بنجاح'**
  String get profilePortfolioAdded;

  /// No description provided for @profilePortfolioDeleted.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف العمل بنجاح'**
  String get profilePortfolioDeleted;

  /// No description provided for @profileMenuDetailedReports.
  ///
  /// In ar, this message translates to:
  /// **'تقاريري التفصيلية'**
  String get profileMenuDetailedReports;

  /// No description provided for @profileMenuMyRatings.
  ///
  /// In ar, this message translates to:
  /// **'تقييماتي'**
  String get profileMenuMyRatings;

  /// No description provided for @profileStatsMonthlyEarnings.
  ///
  /// In ar, this message translates to:
  /// **'أرباح الشهر'**
  String get profileStatsMonthlyEarnings;

  /// No description provided for @profileGrowthUp.
  ///
  /// In ar, this message translates to:
  /// **'↑ {percentage}%'**
  String profileGrowthUp(String percentage);

  /// No description provided for @profileGrowthDown.
  ///
  /// In ar, this message translates to:
  /// **'↓ {percentage}%'**
  String profileGrowthDown(String percentage);

  /// No description provided for @profileStatsRating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get profileStatsRating;

  /// No description provided for @profileStatsCompletion.
  ///
  /// In ar, this message translates to:
  /// **'إكمال الطلبات'**
  String get profileStatsCompletion;

  /// No description provided for @profileWeeklyEarningsTitle.
  ///
  /// In ar, this message translates to:
  /// **'أرباح هذا الأسبوع'**
  String get profileWeeklyEarningsTitle;

  /// No description provided for @profileWeekSat.
  ///
  /// In ar, this message translates to:
  /// **'س'**
  String get profileWeekSat;

  /// No description provided for @profileWeekSun.
  ///
  /// In ar, this message translates to:
  /// **'ح'**
  String get profileWeekSun;

  /// No description provided for @profileWeekMon.
  ///
  /// In ar, this message translates to:
  /// **'ن'**
  String get profileWeekMon;

  /// No description provided for @profileWeekTue.
  ///
  /// In ar, this message translates to:
  /// **'ث'**
  String get profileWeekTue;

  /// No description provided for @profileWeekWed.
  ///
  /// In ar, this message translates to:
  /// **'ر'**
  String get profileWeekWed;

  /// No description provided for @profileWeekThu.
  ///
  /// In ar, this message translates to:
  /// **'خ'**
  String get profileWeekThu;

  /// No description provided for @profileWeekFri.
  ///
  /// In ar, this message translates to:
  /// **'ج'**
  String get profileWeekFri;

  /// No description provided for @profileProjectedRevenue.
  ///
  /// In ar, this message translates to:
  /// **'الأرباح المتوقعة'**
  String get profileProjectedRevenue;

  /// No description provided for @profileProjectedRevenueHint.
  ///
  /// In ar, this message translates to:
  /// **'من {count} طلبات نشطة (مقبولة + قيد التنفيذ)'**
  String profileProjectedRevenueHint(int count);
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
