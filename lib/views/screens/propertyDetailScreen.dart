import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

import '../../models/used/propertyModel.dart';
import '../../utills/ui_helpers.dart';
import '../../utills/ui_tokens.dart';
import '../compunants/image_components.dart';

/// Full detail view for a single listing.
///
/// Refreshed treatment:
/// - same reading order as the card (photo, price, address, specs, description)
/// - every optional Firestore field is handled, so a listing with missing
///   data renders instead of crashing on a null assertion
/// - the contact actions use one calm bar instead of two loud color blocks
class PropertyDetailScreen extends StatelessWidget {
  final PropertyModel property;

  const PropertyDetailScreen({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final images = property.images?.where((url) => url.isNotEmpty).toList() ??
        const <String>[];
    final hasImages = images.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          property.address?.isNotEmpty == true
              ? property.address!
              : 'تفاصيل العقار',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios_new),
          tooltip: 'رجوع',
        ),
        automaticallyImplyLeading: false,
      ),
      bottomNavigationBar: _ContactBar(property: property),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.lg),
        children: [
          if (hasImages) _ImageGallery(images: images, property: property),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              Space.md,
              Space.md,
              Space.md,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeadlineRow(),
                const SizedBox(height: Space.xs),
                _buildSpecs(),
                if ((property.descr ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: Space.md),
                  const HairlineDivider(),
                  const SizedBox(height: Space.sm),
                  Text('الوصف', style: AppText.sectionTitleStyle()),
                  const SizedBox(height: Space.xs),
                  Text(
                    property.descr!,
                    style: AppText.metadataStyle(
                      size: 14,
                      weight: FontWeight.w400,
                      color: Accent.secondary,
                    ),
                  ),
                ],
                if ((property.username ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: Space.md),
                  Text(
                    'المعلن: ${property.username}',
                    style: AppText.metadataStyle(color: Accent.secondary),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeadlineRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                property.address?.isNotEmpty == true
                    ? property.address!
                    : 'عنوان غير متوفر',
                style: AppText.cardTitleStyle(),
              ),
              const SizedBox(height: Space.xxs),
              Text(
                [
                  property.area,
                  property.city,
                  property.propertyType,
                ].whereType<String>().where((v) => v.isNotEmpty).join(' · '),
                style: AppText.metadataStyle(color: Accent.secondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: Space.sm),
        Text(
          formatPrice(property.price),
          style: AppText.priceStyle(size: 18, color: Accent.primary),
        ),
      ],
    );
  }

  Widget _buildSpecs() {
    final specs = <Widget>[
      if ((property.bedrooms ?? '').isNotEmpty)
        specChip(
          icon: Icons.king_bed_outlined,
          label: '${property.bedrooms} غرف نوم',
          labelColor: Accent.secondary,
        ),
      if ((property.bathrooms ?? '').isNotEmpty)
        specChip(
          icon: Icons.bathtub_outlined,
          label: '${property.bathrooms} حمام',
          labelColor: Accent.secondary,
        ),
      if ((property.kitchen ?? '').isNotEmpty)
        specChip(
          icon: Icons.kitchen_outlined,
          label: '${property.kitchen} مطبخ',
          labelColor: Accent.secondary,
        ),
      if ((property.size ?? '').isNotEmpty)
        specChip(
          icon: Icons.aspect_ratio,
          label: formatMetric(property.size, unit: 'م²'),
          labelColor: Accent.secondary,
        ),
    ];

    if (specs.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: Space.md,
      runSpacing: Space.xs,
      children: specs,
    );
  }
}

/// Swipeable gallery with page dots.
class _ImageGallery extends StatefulWidget {
  final List<String> images;
  final PropertyModel property;

  const _ImageGallery({required this.images, required this.property});

  @override
  State<_ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<_ImageGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            itemCount: widget.images.length,
            onPageChanged: (index) => setState(() => _index = index),
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: Space.xs),
              child: PropertyImageView(
                imageUrl: widget.images[index],
                property: widget.property,
              ),
            ),
          ),
          if (widget.images.length > 1)
            Padding(
              padding: const EdgeInsets.only(bottom: Space.xs),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.images.length, (index) {
                  final isActive = index == _index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    height: 8,
                    width: isActive ? 18 : 8,
                    decoration: BoxDecoration(
                      color: isActive
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}

/// Call / WhatsApp actions for a listing.
class _ContactBar extends StatelessWidget {
  final PropertyModel property;

  const _ContactBar({required this.property});

  @override
  Widget build(BuildContext context) {
    final phone = property.usernumber?.trim() ?? '';
    if (phone.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        Space.md,
        Space.sm,
        Space.md,
        Space.sm,
      ),
      decoration: BoxDecoration(
        color: AppSurface.card,
        border: Border(top: BorderSide(color: Accent.hairline)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _call(phone),
                icon: const Icon(Icons.call, size: 18),
                label: const Text('اتصل'),
                style: FilledButton.styleFrom(
                  backgroundColor: Accent.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, Touch.minTarget),
                ),
              ),
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _openWhatsApp(phone),
                icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 18),
                label: const Text('واتساب'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Accent.primary,
                  side: const BorderSide(color: Accent.hairline),
                  minimumSize: const Size(0, Touch.minTarget),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _call(String phone) async {
    await FlutterPhoneDirectCaller.callNumber(phone);
  }

  Future<void> _openWhatsApp(String phone) async {
    final digits = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    final normalized = digits.startsWith('+')
        ? digits
        : digits.startsWith('0')
            ? '+2$digits'
            : '+20$digits';
    final link = WhatsAppUnilink(phoneNumber: normalized, text: '');
    final uri = Uri.parse('$link');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

