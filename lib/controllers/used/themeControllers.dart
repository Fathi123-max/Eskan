import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Holds the light/dark preference and persists it between launches.
///
/// Storage access is best-effort: if the box is unavailable (for example in
/// unit tests or before `GetStorage.init`), the in-memory preference still
/// works instead of throwing.
class ThemeController extends GetxController {
  static const _storageKey = 'isDarkTheme';

  /// Set to true once `GetStorage.init()` has completed.
  ///
  /// Unit tests and early startup can construct the controller before storage
  /// exists; in that case the theme still works, it just is not persisted.
  static bool persistenceEnabled = false;

  final RxBool _isDarkTheme = false.obs;

  bool get isDarkTheme => _isDarkTheme.value;

  @override
  void onInit() {
    super.onInit();
    if (persistenceEnabled) {
      _isDarkTheme.value = _readPersisted() ?? false;
    }
  }

  void toggleTheme() {
    setDarkMode(!_isDarkTheme.value);
  }

  void setDarkMode(bool value) {
    _isDarkTheme.value = value;
    if (persistenceEnabled) {
      _persist(value);
    }
    update();
  }

  bool? _readPersisted() {
    try {
      return GetStorage().read<bool>(_storageKey);
    } catch (_) {
      return null;
    }
  }

  void _persist(bool value) {
    try {
      GetStorage().write(_storageKey, value);
    } catch (_) {
      // Persistence is optional; the in-memory value is still correct.
    }
  }
}
