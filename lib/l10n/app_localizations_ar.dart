// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إسكان';

  @override
  String get home => 'الرئيسية';

  @override
  String get favorites => 'المفضلة';

  @override
  String get myServices => 'عقاراتي';

  @override
  String get search => 'البحث';

  @override
  String get welcome => 'أهلا بكم فى إسكان';

  @override
  String get featured => 'عناصر مميزة';

  @override
  String get recentlyAdded => 'مضاف حديثا';

  @override
  String get noProperties => 'لم تضف عقارات بعد';

  @override
  String get addProperty => 'أضف عقار';

  @override
  String get propertyName => 'اسم العقار';

  @override
  String get propertyType => 'نوع العقار';

  @override
  String get selectCity => 'اختر المدينة';

  @override
  String get selectArea => 'اختر المنطقة';

  @override
  String get area => 'المنطقة';

  @override
  String get size => 'المساحة';

  @override
  String get sizeHint => 'المساحة بالمتر';

  @override
  String get bedrooms => 'غرف النوم';

  @override
  String get bedroomsHint => 'عدد غرف النوم';

  @override
  String get bathrooms => 'الحمامات';

  @override
  String get bathroomsHint => 'عدد الحمامات';

  @override
  String get kitchen => 'المطبخ';

  @override
  String get kitchenHint => 'عدد المطابخ';

  @override
  String get halls => 'قاعات الاستقبال';

  @override
  String get hallsHint => 'عدد أماكن الاستقبال';

  @override
  String get price => 'السعر';

  @override
  String get rentPrice => 'الإيجار / الشهر';

  @override
  String get description => 'الوصف';

  @override
  String get descriptionHint => 'وصف العقار';

  @override
  String get selectImages => 'اختر الصور';

  @override
  String get saveProperty => 'حفظ العقار';

  @override
  String get propertyAdded => 'تمت إضافة العقار';

  @override
  String get somethingWentWrong => 'حدث خطأ ما';

  @override
  String get selectImagesFirst => 'يرجى اختيار الصور أولاً';

  @override
  String get address => 'العنوان';

  @override
  String get addressHint => 'أدخل عنوان العقار';

  @override
  String get city => 'المدينة';

  @override
  String get areaName => 'المنطقة';

  @override
  String get propertyFor => 'نوع الإعلان';

  @override
  String get forSale => 'للبيع';

  @override
  String get forRent => 'للإيجار';

  @override
  String get accountSettings => 'إعدادات الحساب';

  @override
  String get name => 'الاسم';

  @override
  String get phone => 'الهاتف';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get noAccount => 'ليس لديك حساب';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get searchPlaceholder => 'ابحث باسم المنطقة';

  @override
  String get filters => 'الفلاتر';

  @override
  String get searchButton => 'بحث';

  @override
  String get selectCityHint => 'أدخل اسم المدينة';

  @override
  String get selectProperty => 'اختر العقار';

  @override
  String get selectService => 'اختر الخدمة';

  @override
  String get serviceName => 'اسم الخدمة';

  @override
  String get serviceProvider => 'مقدم العقار';

  @override
  String get typeOfService => 'نوع العقار';

  @override
  String get enterInfo => 'أدخل معلوماتك';

  @override
  String get enterPropertyDetails => 'أدخل تفاصيل العقار لتدراجه في الإعلانات';

  @override
  String get noResults => 'لا توجد نتائج بحث';

  @override
  String get searchResults => 'نتائج البحث';

  @override
  String priceLabel(String price) {
    return '$price جنيه';
  }

  @override
  String bedroomsLabel(String count) {
    return '$count غرف نوم';
  }

  @override
  String bathroomsLabel(String count) {
    return '$count حمام';
  }

  @override
  String sizeLabel(String size) {
    return '$size متر';
  }

  @override
  String get detailHeader => 'تفاصيل العقار';

  @override
  String get contactOwner => 'اتصل بالمُلك';

  @override
  String get shareProperty => 'شارك العقار';

  @override
  String get addToFavorites => 'أضف للمفضلة';

  @override
  String get removeFromFavorites => 'إزالة من المفضلة';

  @override
  String ownerName(String name) {
    return 'المالك: $name';
  }

  @override
  String get propertyDetails => 'تفاصيل العقار';

  @override
  String get actionRequired => 'خطوة مطلوبة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get error => 'حدث خطأ';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noInternet => 'لا يوجد اتصال بالإنترنت';

  @override
  String get tryAgain => 'حاول مرة أخرى';
}
