import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:haider/models/used/propertyModel.dart';

import '../../controllers/used/favourateController.dart';
import '../../utills/ui_helpers.dart';
import '../../utills/ui_tokens.dart';
import '../screens/propertyDetailScreen.dart';

/// Property card widget displaying property image, details, and price.
///
/// Refreshed card treatment:
/// - calmer surface with one honest accent instead of a decorative shadow on
///   every card
/// - clearer reading order for RTL: photo, price, address, city, specs
/// - accessible favorite hit target with a real minimum touch size
/// - null-safe badges and labels that never collapse into empty strings
class RealViewCard extends StatelessWidget {
  /// The property to display.
  final PropertyModel property;

  /// Creates a [RealViewCard] for the given property.
  const RealViewCard({super.key, required this.property});

  FavoritesController get _favorites => Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => PropertyDetailScreen(property: property)),
      child: Container(
        margin: const EdgeInsets.all(Space.sm),
        decoration: BoxDecoration(
          color: AppSurface.card,
          borderRadius: Radii.cardRadius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: Radii.cardRadius,
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              _buildImage(),
              _buildInfoOverlay(),
              _buildTypeBadge(),
              _buildAreaBadge(),
              _buildFavoriteChip(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Keep the photo large enough to judge the home, but not taller than
        // the card needs to be on narrow screens.
        final width = constraints.maxWidth.isFinite ? constraints.maxWidth : 320.0;
        final imageHeight = width > 360 ? width * 0.62 : width * 0.7;

        return CachedNetworkImage(
          imageUrl: property.firstImageUrl ?? '',
          fit: BoxFit.cover,
          width: double.infinity,
          height: imageHeight,
          placeholder: (context, url) => Container(
            height: imageHeight,
            color: AppSurface.variant,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            height: imageHeight,
            color: AppSurface.variant,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.broken_image,
                  size: 36,
                  color: Accent.hairline,
                ),
                const SizedBox(height: Space.xs),
                Text(
                  'صورة غير متاحة',
                  style: AppText.metadataStyle(color: Accent.secondary),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoOverlay() {
    return PositionedDirectional(
      bottom: 0,
      start: 0,
      end: 0,
      child: Container(
        padding: const EdgeInsets.all(Space.sm),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: 0.68),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPriceRow(),
            const SizedBox(height: Space.xxs),
            Text(
              property.address?.isNotEmpty == true
                  ? property.address!
                  : 'عنوان غير متوفر',
              style: AppText.cardTitleStyle(color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: Space.xxs),
            _buildCityRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow() {
    return Row(
      children: [
        Expanded(child: _buildSpecsRow()),
        const SizedBox(width: Space.xs),
        Text(
          formatPrice(property.price),
          style: AppText.priceStyle(color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildSpecsRow() {
    return Wrap(
      spacing: Space.xs,
      runSpacing: Space.xxs,
      children: [
        if (property.propertyFor?.isNotEmpty == true)
          specChip(
            icon: Icons.sell_outlined,
            label: property.propertyFor!,
            iconColor: Colors.white70,
            textColor: Colors.white,
          ),
        if (property.bedrooms?.isNotEmpty == true)
          specChip(
            icon: Icons.king_bed_outlined,
            label: '${property.bedrooms} غرف',
            iconColor: Colors.white70,
            textColor: Colors.white,
          ),
        if (property.bathrooms?.isNotEmpty == true)
          specChip(
            icon: Icons.bathtub_outlined,
            label: '${property.bathrooms} حمام',
            iconColor: Colors.white70,
            textColor: Colors.white,
          ),
        if (property.size?.isNotEmpty == true)
          specChip(
            icon: Icons.aspect_ratio,
            label: formatMetric(property.size, unit: 'م²'),
            iconColor: Colors.white70,
            textColor: Colors.white,
          ),
      ],
    );
  }

  Widget _buildCityRow() {
    final city = property.city;
    if (city == null || city.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.location_on, color: Accent.warm, size: 12),
        const SizedBox(width: Space.xxs),
        Flexible(
          child: Text(
            city,
            style: AppText.metadataStyle(color: Colors.white70),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildTypeBadge() {
    final type = property.propertyType;
    if (type == null || type.isEmpty) {
      return const SizedBox.shrink();
    }

    return PositionedDirectional(
      top: Space.sm,
      start: Space.sm,
      child: _badge(type),
    );
  }

  Widget _buildAreaBadge() {
    final area = property.area;
    if (area == null || area.isEmpty) {
      return const SizedBox.shrink();
    }

    return PositionedDirectional(
      bottom: 96,
      start: Space.sm,
      child: _badge(area),
    );
  }

  Widget _badge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.xs,
        vertical: Space.xxs,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: Radii.chipRadius,
      ),
      child: Text(
        label,
        style: AppText.metadataStyle(
          color: Accent.primary,
          weight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildFavoriteChip() {
    final userId = property.currentUserId;
    final canFavorite = userId != null && userId.isNotEmpty;

    return PositionedDirectional(
      top: Space.xxs,
      end: Space.xxs,
      child: Obx(() {
        final isFav = canFavorite && _favorites.isFavorite(userId);
        return FavoriteChip(
          isFavorite: isFav,
          accessibilityLabel: isFav ? 'إزالة من المفضلة' : 'أضف للمفضلة',
          onPressed: () {
            if (!canFavorite) return;
            if (isFav) {
              _favorites.removeFromFavorites(property);
            } else {
              _favorites.addToFavorites(property);
            }
          },
        );
      }),
    );
  }
}
