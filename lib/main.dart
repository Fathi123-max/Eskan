import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:haider/controllers/used/themeControllers.dart';
import 'package:haider/utills/localzation.dart';
import 'package:haider/utills/themes.dart';
import 'package:haider/views/screens/homeView.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import 'utills/app_bindings.dart';
import 'utills/app_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await GetStorage.init();
  ThemeController.persistenceEnabled = true;

  // The theme is read while GetMaterialApp is built, so it has to exist first.
  Get.put(ThemeController(), permanent: true);

  // Register every controller before the first screen builds.
  AppBindings().dependencies();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
      statusBarColor: Colors.transparent,
    ),
  );

  // OneSignal setup. Kept quiet in release builds.
  if (kDebugMode) {
    OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  }
  OneSignal.initialize(AppConfig.onesignalAppId);
  OneSignal.Notifications.requestPermission(true);

  runApp(const MyApp());
}

/// Main application widget.
///
/// Uses GetX for state management and dependency injection.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: Get.find<ThemeController>(),
      builder: (themeController) {
        return GetMaterialApp(
          translations: Languages(),
          locale: const Locale('ar', 'EG'),
          fallbackLocale: const Locale('ar', 'EG'),
          debugShowCheckedModeBanner: false,
          title: 'إسكان',
          defaultTransition: Transition.cupertino,
          theme: buildTheme(Brightness.light),
          darkTheme: buildTheme(Brightness.dark),
          themeMode:
              themeController.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
          home: const Home(),
        );
      },
    );
  }
}
