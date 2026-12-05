import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_ui_firestore/firebase_ui_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:haider/controllers/used/rentAndRentOutController.dart';
import 'package:haider/models/used/propertyModel.dart';
import 'package:haider/views/compunants/fab.dart';
import 'package:haider/views/used/info.dart';

import '../../utills/ui_tokens.dart';
import '../compunants/rentviewcard.dart';
import '../screens/avancedSearchPage.dart';

/// Home page displaying featured and recently added properties.
///
/// Refreshed treatment:
/// - token-driven typography and spacing instead of repeated inline styles
/// - calmer section headers
/// - a real loading skeleton for the list while data is loading
/// - an empty state that tells the user what to do next
class HomePage extends StatelessWidget {
  /// Breakpoint for large screen layouts (tablets, desktops).
  static const double largeScreenMinWidth = 600.0;

  RentAndRentOutController get _controller =>
      Get.find<RentAndRentOutController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildSearchButton(context),
      body: SafeArea(child: _buildBody(context)),
    );
  }

  Widget _buildSearchButton(BuildContext context) {
    return SearchButton(
      text: 'البحث',
      icon: Icons.location_city,
      onTap: () => Get.to(() => const PropertySearchPage()),
      semanticsLabel: 'بحث عن عقارات',
    );
  }

  Widget _buildBody(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _controller.getAllRentProperty,
      child: _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Obx(() {
      if (_controller.isLoading.value) {
        return _buildLoadingState();
      }

      if (_controller.allRentList.isEmpty) {
        return _buildEmptyState(context);
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > largeScreenMinWidth) {
            return _buildLargeScreenLayout(constraints.maxWidth);
          }
          return _buildMobileLayout(constraints.maxWidth);
        },
      );
    });
  }

  Widget _buildLoadingState() {
    return ListView(
      children: [
        _buildHeader(),
        _buildSectionHeader('عناصر مميزة'),
        _buildLoadingStrip(),
        _buildSectionHeader('مضاف حديثا'),
        _buildLoadingStrip(),
      ],
    );
  }

  Widget _buildLoadingStrip() {
    return SizedBox(
      height: 280,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.only(start: Space.sm),
        itemCount: 3,
        separatorBuilder: (_, __) => const SizedBox(width: Space.sm),
        itemBuilder: (_, index) => const _LoadingCardPlaceholder(),
      ),
    );
  }

  Widget _buildMobileLayout(double maxWidth) {
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.only(bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          _buildFeaturedSection(maxWidth),
          _buildRecentlyAddedSection(),
        ],
      ),
    );
  }

  Widget _buildLargeScreenLayout(double maxWidth) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: Space.md),
                _buildFeaturedSection(maxWidth / 2),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _buildRecentlyAddedSection()),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(Space.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'أهلا بكم فى إسكان',
              style: AppText.headline(),
            ),
          ),
          InkWell(
            onTap: () => Get.to(() => Info()),
            customBorder: const CircleBorder(),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage('assets/services.png'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: Space.sm,
        vertical: Space.xs,
      ),
      child: Text(title, style: AppText.sectionTitleStyle()),
    );
  }

  Widget _buildFeaturedSection(double maxWidth) {
    final isWide = maxWidth > largeScreenMinWidth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('عناصر مميزة'),
        CarouselSlider(
          options: CarouselOptions(
            height: 260,
            enlargeCenterPage: true,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayAnimationDuration: const Duration(milliseconds: 700),
            autoPlayCurve: Curves.easeInOut,
            enableInfiniteScroll: true,
            viewportFraction: isWide ? 0.55 : 0.86,
          ),
          items: _controller.allRentList
              .map((property) => RealViewCard(property: property))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildRecentlyAddedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('مضاف حديثا'),
        FirestoreListView<Map<String, dynamic>>(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          pageSize: 10,
          query: _controller.getAllRentPropertyFirestorePagnation(),
          itemBuilder: (context, snapshot) {
            final data = snapshot.data();
            if (data == null) {
              return const SizedBox.shrink();
            }
            return RealViewCard(property: PropertyModel.fromMap(data));
          },
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Column(
                mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.home_work_outlined,
              size: 56,
              color: Accent.hairline,
            ),
            const SizedBox(height: Space.md),
            Text(
              'لم تضف عقارات بعد',
              style: AppText.sectionTitleStyle(color: Accent.primary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.xs),
            Text(
              'اسحب للتحديث أو اضغط البحث لاستعراض العقارات المتاحة',
              style: AppText.metadataStyle(color: Accent.secondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.md),
            FilledButton.icon(
              onPressed: () => _controller.getAllRentProperty(),
              icon: const Icon(Icons.refresh),
              label: const Text('تحديث'),
            ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A skeleton placeholder that mirrors the refreshed card shape.
class _LoadingCardPlaceholder extends StatelessWidget {
  const _LoadingCardPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsetsDirectional.only(end: Space.sm),
      decoration: BoxDecoration(
        color: AppSurface.variant,
        borderRadius: Radii.cardRadius,
      ),
      child: const ClipRRect(
        borderRadius: Radii.cardRadius,
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(Space.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Bar(widthFactor: 1),
                  SizedBox(height: Space.xxs),
                  _Bar(widthFactor: 0.55),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double widthFactor;

  const _Bar({required this.widthFactor});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 12,
        decoration: BoxDecoration(
          color: Accent.hairline,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}
