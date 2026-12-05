import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:haider/models/used/propertyModel.dart';
import 'package:haider/utills/ui_tokens.dart';
import 'package:haider/views/screens/search_results.dart';

import '../../controllers/used/citycontroller.dart';
import '../../controllers/used/search_controller.dart';

/// Search screen where users choose a city and enter a location query.
///
/// Refreshed treatment:
/// - calmer search surface instead of a hard card with a hard elevation
/// - one honest accent for the primary action
/// - Arabic labels and hint text everywhere
/// - a clear in-progress state while the query runs
class PropertySearchPage extends StatefulWidget {
  const PropertySearchPage({super.key});

  @override
  State<PropertySearchPage> createState() => _PropertySearchPageState();
}

class _PropertySearchPageState extends State<PropertySearchPage> {
  String? city;
  final SearchControllerCustom searchControllerCustom = Get.find();
  final TextEditingController searchController = TextEditingController();

  bool isSearching = false;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cityController = Get.find<CityController>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('البحث'),
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios_new),
          tooltip: 'رجوع',
        ),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.md),
        children: [
          _buildSearchField(),
          const SizedBox(height: Space.md),
          Obx(() {
            final cities = cityController.cityList
                .map((item) => item.cityname)
                .whereType<String>()
                .toList();

            // Keep the selection valid if the city list changes.
            if (city != null && !cities.contains(city)) {
              city = null;
            }

            return _FilterCard(
              city: city,
              cities: cities,
              onCityChanged: (value) => setState(() => city = value),
            );
          }),
          const SizedBox(height: Space.md),
          _buildSearchAction(),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: searchController,
      textInputAction: TextInputAction.search,
      onSubmitted: (_) => _performSearch(),
      decoration: InputDecoration(
        hintText: 'ابحث باسم المنطقة',
        prefixIcon: const Icon(Icons.search, color: Accent.primary),
        suffixIcon: IconButton(
          icon: const Icon(Icons.clear),
          tooltip: 'مسح',
          onPressed: searchController.clear,
        ),
        filled: true,
        fillColor: AppSurface.variant,
        border: OutlineInputBorder(
          borderRadius: Radii.cardRadius,
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSearchAction() {
    if (isSearching) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: Space.md),
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: Touch.minTarget,
      child: FilledButton.icon(
        onPressed: _performSearch,
        icon: const Icon(Icons.search),
        label: const Text('بحث'),
        style: FilledButton.styleFrom(
          backgroundColor: Accent.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: Radii.chipRadius),
        ),
      ),
    );
  }

  Future<void> _performSearch() async {
    if (isSearching) return;

    setState(() => isSearching = true);

    List<PropertyModel> results = [];
    try {
      results = await searchControllerCustom.performSearch(
        city: city,
        searchText: searchController.text.trim(),
      );
    } catch (_) {
      if (mounted) {
        Get.showSnackbar(
          const GetSnackBar(
            message: 'تعذر إكمال البحث، حاول مرة أخرى',
            duration: Duration(seconds: 3),
          ),
        );
      }
      return;
    } finally {
      if (mounted) {
        setState(() => isSearching = false);
      }
    }

    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchResultPage(propertyModelList: results),
      ),
    );
  }
}

class _FilterCard extends StatelessWidget {
  final String? city;
  final List<String> cities;
  final ValueChanged<String?> onCityChanged;

  const _FilterCard({
    required this.city,
    required this.cities,
    required this.onCityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Space.md),
      decoration: BoxDecoration(
        color: AppSurface.card,
        borderRadius: Radii.cardRadius,
        border: Border.all(color: Accent.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('الفلاتر', style: AppText.sectionTitleStyle()),
          const SizedBox(height: Space.sm),
          DropdownButtonFormField<String>(
            initialValue: city,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: 'اختر المدينة',
              border: OutlineInputBorder(borderRadius: Radii.chipRadius),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: Space.sm,
                vertical: Space.xs,
              ),
            ),
            items: cities
                .map(
                  (name) => DropdownMenuItem<String>(
                    value: name,
                    child: Text(name),
                  ),
                )
                .toList(),
            onChanged: onCityChanged,
          ),
        ],
      ),
    );
  }
}
