import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:haider/controllers/used/themeControllers.dart';

void main() {
  tearDown(Get.reset);

  group('ThemeController', () {
    test('starts in light mode', () {
      final controller = ThemeController();

      expect(controller.isDarkTheme, isFalse);
    });

    test('toggleTheme switches to dark', () {
      final controller = ThemeController();

      controller.toggleTheme();

      expect(controller.isDarkTheme, isTrue);
    });

    test('toggleTheme switches back to light', () {
      final controller = ThemeController();

      controller.toggleTheme();
      controller.toggleTheme();

      expect(controller.isDarkTheme, isFalse);
    });

    test('setDarkMode applies the requested value', () {
      final controller = ThemeController();

      controller.setDarkMode(true);
      expect(controller.isDarkTheme, isTrue);

      controller.setDarkMode(false);
      expect(controller.isDarkTheme, isFalse);
    });

    test('notifies listeners when the theme changes', () {
      final controller = ThemeController();
      var notifications = 0;

      controller.addListener(() => notifications++);
      controller.toggleTheme();

      expect(notifications, 1);
    });
  });
}
