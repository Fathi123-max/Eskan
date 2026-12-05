import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../controllers/used/addpropertyController.dart';
import '../controllers/used/catogryconroller.dart';
import '../controllers/used/citycontroller.dart';
import '../controllers/used/currentUserInfoController.dart';
import '../controllers/used/draweController.dart';
import '../controllers/used/favourateController.dart';
import '../controllers/used/getSellAndBuyPropertController.dart';
import '../controllers/used/pageViewController.dart';
import '../controllers/used/rentAndRentOutController.dart';
import '../controllers/used/search_controller.dart';
import '../controllers/used/themeControllers.dart';

/// Centralized bindings for all app controllers.
///
/// Register once here and use `Get.find()` everywhere else. Registration is
/// idempotent so a re-run of the bindings never throws.
class AppBindings extends Bindings {
  /// Creates the app binding set.
  AppBindings();
  @override
  void dependencies() {
    _putIfMissing(() => ThemeController(), permanent: true);
    _putIfMissing(() => FavoritesController(), permanent: true);

    // Controllers that may be accessed from multiple places.
    _putIfMissing(() => RentAndRentOutController());
    _putIfMissing(() => GetSellAndBuyPropertyController());
    _putIfMissing(() => CityController());
    _putIfMissing(() => CategoryController());
    _putIfMissing(() => DraweController());
    _putIfMissing(() => PageViewController());
    _putIfMissing(() => CurrentUserInfoController());
    _putIfMissing(() => AddPropertyController());
    _putIfMissing(() => SearchControllerCustom());
  }

  void _putIfMissing<T>(T Function() builder, {bool permanent = false}) {
    if (!Get.isRegistered<T>()) {
      Get.put<T>(builder(), permanent: permanent);
    }
  }
}

/// Convenience accessor used across the UI.
GetStorage get storage => GetStorage();
