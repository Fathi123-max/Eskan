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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar')];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'إسكان'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @favorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favorites;

  /// No description provided for @myServices.
  ///
  /// In ar, this message translates to:
  /// **'عقاراتي'**
  String get myServices;

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'البحث'**
  String get search;

  /// No description provided for @welcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلا بكم فى إسكان'**
  String get welcome;

  /// No description provided for @featured.
  ///
  /// In ar, this message translates to:
  /// **'عناصر مميزة'**
  String get featured;

  /// No description provided for @recentlyAdded.
  ///
  /// In ar, this message translates to:
  /// **'مضاف حديثا'**
  String get recentlyAdded;

  /// No description provided for @noProperties.
  ///
  /// In ar, this message translates to:
  /// **'لم تضف عقارات بعد'**
  String get noProperties;

  /// No description provided for @addProperty.
  ///
  /// In ar, this message translates to:
  /// **'أضف عقار'**
  String get addProperty;

  /// No description provided for @propertyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العقار'**
  String get propertyName;

  /// No description provided for @propertyType.
  ///
  /// In ar, this message translates to:
  /// **'نوع العقار'**
  String get propertyType;

  /// No description provided for @selectCity.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدينة'**
  String get selectCity;

  /// No description provided for @selectArea.
  ///
  /// In ar, this message translates to:
  /// **'اختر المنطقة'**
  String get selectArea;

  /// No description provided for @area.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get area;

  /// No description provided for @size.
  ///
  /// In ar, this message translates to:
  /// **'المساحة'**
  String get size;

  /// No description provided for @sizeHint.
  ///
  /// In ar, this message translates to:
  /// **'المساحة بالمتر'**
  String get sizeHint;

  /// No description provided for @bedrooms.
  ///
  /// In ar, this message translates to:
  /// **'غرف النوم'**
  String get bedrooms;

  /// No description provided for @bedroomsHint.
  ///
  /// In ar, this message translates to:
  /// **'عدد غرف النوم'**
  String get bedroomsHint;

  /// No description provided for @bathrooms.
  ///
  /// In ar, this message translates to:
  /// **'الحمامات'**
  String get bathrooms;

  /// No description provided for @bathroomsHint.
  ///
  /// In ar, this message translates to:
  /// **'عدد الحمامات'**
  String get bathroomsHint;

  /// No description provided for @kitchen.
  ///
  /// In ar, this message translates to:
  /// **'المطبخ'**
  String get kitchen;

  /// No description provided for @kitchenHint.
  ///
  /// In ar, this message translates to:
  /// **'عدد المطابخ'**
  String get kitchenHint;

  /// No description provided for @halls.
  ///
  /// In ar, this message translates to:
  /// **'قاعات الاستقبال'**
  String get halls;

  /// No description provided for @hallsHint.
  ///
  /// In ar, this message translates to:
  /// **'عدد أماكن الاستقبال'**
  String get hallsHint;

  /// No description provided for @price.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get price;

  /// No description provided for @rentPrice.
  ///
  /// In ar, this message translates to:
  /// **'الإيجار / الشهر'**
  String get rentPrice;

  /// No description provided for @description.
  ///
  /// In ar, this message translates to:
  /// **'الوصف'**
  String get description;

  /// No description provided for @descriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'وصف العقار'**
  String get descriptionHint;

  /// No description provided for @selectImages.
  ///
  /// In ar, this message translates to:
  /// **'اختر الصور'**
  String get selectImages;

  /// No description provided for @saveProperty.
  ///
  /// In ar, this message translates to:
  /// **'حفظ العقار'**
  String get saveProperty;

  /// No description provided for @propertyAdded.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة العقار'**
  String get propertyAdded;

  /// No description provided for @somethingWentWrong.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ ما'**
  String get somethingWentWrong;

  /// No description provided for @selectImagesFirst.
  ///
  /// In ar, this message translates to:
  /// **'يرجى اختيار الصور أولاً'**
  String get selectImagesFirst;

  /// No description provided for @address.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get address;

  /// Hint text for the property address field
  ///
  /// In ar, this message translates to:
  /// **'أدخل عنوان العقار'**
  String get addressHint;

  /// No description provided for @city.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get city;

  /// No description provided for @areaName.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة'**
  String get areaName;

  /// No description provided for @propertyFor.
  ///
  /// In ar, this message translates to:
  /// **'نوع الإعلان'**
  String get propertyFor;

  /// No description provided for @forSale.
  ///
  /// In ar, this message translates to:
  /// **'للبيع'**
  String get forSale;

  /// No description provided for @forRent.
  ///
  /// In ar, this message translates to:
  /// **'للإيجار'**
  String get forRent;

  /// No description provided for @accountSettings.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الحساب'**
  String get accountSettings;

  /// No description provided for @name.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get name;

  /// No description provided for @phone.
  ///
  /// In ar, this message translates to:
  /// **'الهاتف'**
  String get phone;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @noAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب'**
  String get noAccount;

  /// No description provided for @editProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get editProfile;

  /// No description provided for @searchPlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم المنطقة'**
  String get searchPlaceholder;

  /// No description provided for @filters.
  ///
  /// In ar, this message translates to:
  /// **'الفلاتر'**
  String get filters;

  /// No description provided for @searchButton.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get searchButton;

  /// No description provided for @selectCityHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المدينة'**
  String get selectCityHint;

  /// No description provided for @selectProperty.
  ///
  /// In ar, this message translates to:
  /// **'اختر العقار'**
  String get selectProperty;

  /// No description provided for @selectService.
  ///
  /// In ar, this message translates to:
  /// **'اختر الخدمة'**
  String get selectService;

  /// No description provided for @serviceName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الخدمة'**
  String get serviceName;

  /// No description provided for @serviceProvider.
  ///
  /// In ar, this message translates to:
  /// **'مقدم العقار'**
  String get serviceProvider;

  /// No description provided for @typeOfService.
  ///
  /// In ar, this message translates to:
  /// **'نوع العقار'**
  String get typeOfService;

  /// No description provided for @enterInfo.
  ///
  /// In ar, this message translates to:
  /// **'أدخل معلوماتك'**
  String get enterInfo;

  /// No description provided for @enterPropertyDetails.
  ///
  /// In ar, this message translates to:
  /// **'أدخل تفاصيل العقار لتدراجه في الإعلانات'**
  String get enterPropertyDetails;

  /// No description provided for @noResults.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج بحث'**
  String get noResults;

  /// No description provided for @searchResults.
  ///
  /// In ar, this message translates to:
  /// **'نتائج البحث'**
  String get searchResults;

  /// No description provided for @priceLabel.
  ///
  /// In ar, this message translates to:
  /// **'{price} جنيه'**
  String priceLabel(String price);

  /// No description provided for @bedroomsLabel.
  ///
  /// In ar, this message translates to:
  /// **'{count} غرف نوم'**
  String bedroomsLabel(String count);

  /// No description provided for @bathroomsLabel.
  ///
  /// In ar, this message translates to:
  /// **'{count} حمام'**
  String bathroomsLabel(String count);

  /// No description provided for @sizeLabel.
  ///
  /// In ar, this message translates to:
  /// **'{size} متر'**
  String sizeLabel(String size);

  /// No description provided for @detailHeader.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل العقار'**
  String get detailHeader;

  /// No description provided for @contactOwner.
  ///
  /// In ar, this message translates to:
  /// **'اتصل بالمُلك'**
  String get contactOwner;

  /// No description provided for @shareProperty.
  ///
  /// In ar, this message translates to:
  /// **'شارك العقار'**
  String get shareProperty;

  /// No description provided for @addToFavorites.
  ///
  /// In ar, this message translates to:
  /// **'أضف للمفضلة'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In ar, this message translates to:
  /// **'إزالة من المفضلة'**
  String get removeFromFavorites;

  /// No description provided for @ownerName.
  ///
  /// In ar, this message translates to:
  /// **'المالك: {name}'**
  String ownerName(String name);

  /// No description provided for @propertyDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل العقار'**
  String get propertyDetails;

  /// No description provided for @actionRequired.
  ///
  /// In ar, this message translates to:
  /// **'خطوة مطلوبة'**
  String get actionRequired;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @loading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل...'**
  String get loading;

  /// No description provided for @error.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ'**
  String get error;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @noInternet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت'**
  String get noInternet;

  /// No description provided for @tryAgain.
  ///
  /// In ar, this message translates to:
  /// **'حاول مرة أخرى'**
  String get tryAgain;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar'].contains(locale.languageCode);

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
