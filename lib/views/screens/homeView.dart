import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:haider/controllers/used/pageViewController.dart';

import '../../controllers/used/draweController.dart';
import '../../utills/ui_tokens.dart';

/// Main home screen with bottom navigation.
///
/// Refreshed treatment:
/// - token-driven bottom navigation colors and labels
/// - calmer surface background so the tabs sit on a real surface
/// - consistent active/unselected styling without hard-coded grey/blue pairs
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late final PageViewController pageViewController;
  final RxInt selectedIndex = 0.obs;

  @override
  void initState() {
    super.initState();
    pageViewController = Get.find();
    selectedIndex.value = pageViewController.pageViewIndex.value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageViewController.pageController.value,
        onPageChanged: _onPageChanged,
        children: pageViewController.pageViewItems,
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppSurface.card,
        border: Border(
          top: BorderSide(color: Accent.hairline, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Obx(
          () => BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: selectedIndex.value,
            onTap: _onTabTapped,
            items: const [
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.home_rounded),
                icon: Icon(Icons.home_outlined),
                label: 'الرئيسية',
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.favorite_rounded),
                icon: Icon(Icons.favorite_outline),
                label: 'المفضلة',
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.home_work_rounded),
                icon: Icon(Icons.home_work_outlined),
                label: 'عقاراتي',
              ),
            ],
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Accent.primary,
            unselectedItemColor: Accent.secondary,
          ),
        ),
      ),
    );
  }

  void _onPageChanged(int index) {
    selectedIndex.value = index;
    pageViewController.pageViewIndex.value = index;
  }

  void _onTabTapped(int index) {
    selectedIndex.value = index;
    pageViewController.pageViewIndex.value = index;
    pageViewController.pageController.value.jumpToPage(index);
  }
}
