import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'ui_tokens.dart';

/// Small UI helpers used by the refreshed components.
///
/// These are intentionally boring: formatting, directional padding, and a
/// couple of shared widget builders, so the same choices are not repeated in
/// every card and state widget.

/// Returns padding that respects RTL for horizontal spacing.
EdgeInsetsDirectional paddingDirectional({
  double start = Space.xs,
  double end = Space.xs,
  double top = 0,
  double bottom = 0,
}) {
  return EdgeInsetsDirectional.only(
    start: start,
    end: end,
    top: top,
    bottom: bottom,
  );
}

/// A fade wrapper that respects the platform reduced-motion setting.
///
/// If the platform asks for reduced motion, the child is shown immediately.
Widget reducedMotionFade({
  required Widget child,
  required BuildContext context,
  Duration duration = const Duration(milliseconds: 350),
  bool show = true,
}) {
  if (Motion.prefersReducedMotion(context)) {
    return show ? child : const SizedBox.shrink();
  }
  return AnimatedOpacity(
    duration: duration,
    curve: Curves.easeOut,
    opacity: show ? 1.0 : 0.0,
    child: show ? child : const SizedBox.shrink(),
  );
}

/// Formats a numeric price value as an Arabic-locale price string.
///
/// Keeps the price readable and consistent across cards and detail screens.
String formatPrice(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return '-';
  }
  final numeric = int.tryParse(trimmed)?.toDouble() ??
      double.tryParse(trimmed);
  if (numeric == null) {
    return trimmed;
  }
  return NumberFormat.currency(
    locale: 'ar_EG',
    symbol: 'ج.م',
    decimalDigits: numeric == numeric.roundToDouble() ? 0 : 2,
  ).format(numeric);
}

/// Formats a size/area value with an Arabic metric unit.
String formatMetric(String? value, {String unit = 'م²'}) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return '-';
  }
  final numeric = double.tryParse(trimmed);
  if (numeric != null) {
    return '${formatNumber(numeric)} $unit';
  }
  return '$trimmed $unit';
}

/// Formats a plain number for Arabic-locale display.
String formatNumber(double value) {
  return NumberFormat.decimalPatternDigits(locale: 'ar_EG', decimalDigits: 0)
      .format(value);
}

/// Builds a spec chip row item for a property card.
///
/// Keeps the spec label style and spacing consistent across cards.
Widget specChip({
  required IconData icon,
  required String label,
  Color iconColor = Accent.primary,
  Color? labelColor,
  Color? textColor,
}) {
  final tint = textColor ?? labelColor ?? iconColor;
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, color: iconColor, size: 14),
      const SizedBox(width: Space.xxs),
      Text(
        label,
        style: AppText.metadataStyle(color: tint),
        overflow: TextOverflow.ellipsis,
      ),
    ],
  );
}

/// A small, tappable favorite button placed over a card image.
///
/// Uses a real minimum touch target and a clear selected/non-selected visual
/// without being visually loud.
class FavoriteChip extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onPressed;
  final String? accessibilityLabel;

  const FavoriteChip({
    super.key,
    required this.isFavorite,
    required this.onPressed,
    this.accessibilityLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: accessibilityLabel ??
          (isFavorite ? 'إزالة من المفضلة' : 'أضف للمفضلة'),
      button: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: Touch.minTarget,
          minHeight: Touch.minTarget,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(Radii.pill),
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(Space.xs),
                decoration: BoxDecoration(
                  color: isFavorite
                      ? Accent.warm.withValues(alpha: 0.14)
                      : Colors.white.withValues(alpha: 0.86),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isFavorite ? Icons.favorite_rounded : Icons.favorite_outline,
                  color: isFavorite ? Accent.warm : Accent.primary,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A simple horizontal divider that uses the hairline token.
class HairlineDivider extends StatelessWidget {
  final EdgeInsetsDirectional padding;

  const HairlineDivider({
    super.key,
    this.padding = const EdgeInsetsDirectional.only(top: Space.xxs),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: padding,
      height: 1,
      color: Accent.hairline,
    );
  }
}
