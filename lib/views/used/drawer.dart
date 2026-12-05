import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:haider/models/used/drawerItems.dart';
import 'package:haider/views/screens/google_signin_page.dart';

import '../../controllers/used/draweController.dart';
import '../../controllers/used/pageViewController.dart';
import '../../controllers/used/themeControllers.dart';
import '../../utills/ui_tokens.dart';

/// Drawer widget for app navigation.
///
/// Refreshed treatment:
/// - calmer navigation chrome that reads as a surface, not a loud color block
/// - one consistent active state using the token accent
/// - localized logout label kept, but styled consistently with the rest of the UI
class Drawerwidget extends StatelessWidget {
  const Drawerwidget({super.key});

  @override
  Widget build(BuildContext context) {
    final draweController = Get.find<DraweController>();
    final pageViewController = Get.find<PageViewController>();
    final box = GetStorage();

    return Drawer(
      backgroundColor: AppSurface.card,
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: _buildNavigationList(draweController, pageViewController),
          ),
          _buildThemeToggle(),
          _buildLogoutSection(box),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(Space.sm),
      child: Column(
        children: [
          Image.asset(
            'assets/images/icon.png',
            height: 100,
            width: double.infinity,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: Space.sm),
          Text(
            'إسكان',
            style: AppText.headline(size: 22),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationList(
    DraweController controller,
    PageViewController pageController,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: Space.xs),
      itemCount: controller.drawerItemsList.length,
      itemBuilder: (context, index) {
        final item = controller.drawerItemsList[index];
        final isSelected = controller.selectedDrawerIndex.value == index;

        return _buildNavigationItem(
          item: item,
          isSelected: isSelected,
          onTap: () => _onItemTapped(
            index: index,
            controller: controller,
            pageController: pageController,
            context: context,
          ),
        );
      },
    );
  }

  Widget _buildNavigationItem({
    required DrawerItem item,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: 1.0),
      child: Material(
        color: isSelected ? Accent.primarySoft.withValues(alpha: 0.45) : null,
        borderRadius: Radii.chipRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: Radii.chipRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.sm,
              vertical: Space.sm,
            ),
            child: Row(
              children: [
                Icon(
                  item.icon,
                  color: isSelected ? Accent.primary : Accent.secondary,
                  size: 22,
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    item.title,
                    style: AppText.metadataStyle(
                      size: 14,
                      weight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? Accent.primary : Accent.secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onItemTapped({
    required int index,
    required DraweController controller,
    required PageViewController pageController,
    required BuildContext context,
  }) {
    controller.selectedDrawerIndex.value = index;
    pageController.pageViewIndex.value = 0;
    Navigator.pop(context);
  }

  Widget _buildThemeToggle() {
    final themeController = Get.find<ThemeController>();

    return Obx(() {
      final isDark = themeController.isDarkTheme;
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => themeController.setDarkMode(!isDark),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.md,
              vertical: Space.sm,
            ),
            child: Row(
              children: [
                Icon(
                  isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                  color: Accent.secondary,
                  size: 22,
                ),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    'الوضع الليلي',
                    style: AppText.metadataStyle(
                      size: 14,
                      color: Accent.secondary,
                    ),
                  ),
                ),
                Switch(
                  value: isDark,
                  onChanged: themeController.setDarkMode,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildLogoutSection(GetStorage box) {
    return Container(
      margin: const EdgeInsets.all(Space.sm),
      decoration: BoxDecoration(
        color: Accent.primary,
        borderRadius: Radii.chipRadius,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: Radii.chipRadius,
        child: InkWell(
          onTap: () => _handleLogout(box),
          borderRadius: Radii.chipRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.logout_outlined,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: Space.xs),
                Text(
                  'logout'.tr,
                  style: AppText.metadataStyle(
                    size: 14,
                    color: Colors.white,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogout(GetStorage box) async {
    box.remove('name');
    box.remove('phone');
    box.remove('userId');
    await FirebaseAuth.instance.signOut();
    Get.offAll(() => GoogleLoginScreen());
  }
}
