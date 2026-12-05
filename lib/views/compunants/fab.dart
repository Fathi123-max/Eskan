import 'package:flutter/material.dart';

import '../../utills/ui_helpers.dart';
import '../../utills/ui_tokens.dart';

/// A search affordance used as a floating button or inline action.
///
/// Refreshed treatment:
/// - real minimum touch target instead of a fixed 50x150 box
/// - token-driven colors from the shared token layer
/// - clear label semantics for assistive tech
/// - width adapts to content rather than a hard-coded width that can clip
///   Arabic labels
class SearchButton extends StatelessWidget {
  /// Button text label.
  final String text;

  /// Callback when the button is tapped.
  final VoidCallback onTap;

  /// Optional icon to display before the text.
  final IconData? icon;

  /// Icon tint overrides the token default when provided.
  final Color? iconColor;

  /// Text tint overrides the token default when provided.
  final Color? textColor;

  /// When true, the button keeps a compact fixed width suitable for small
  /// floating buttons. Otherwise it sizes to content.
  final bool compact;

  /// Optional semantic label for assistive tech. Defaults to the visible text.
  final String? semanticsLabel;

  /// Creates a [SearchButton].
  const SearchButton({
    super.key,
    required this.text,
    required this.onTap,
    this.icon,
    this.iconColor,
    this.textColor,
    this.compact = false,
    this.semanticsLabel,
  });

  @override
  Widget build(BuildContext context) {
    final inner = Semantics(
      button: true,
      label: semanticsLabel ?? text,
      child: Material(
        color: Colors.white,
        borderRadius: Radii.chipRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: Radii.chipRadius,
          child: Container(
            height: Touch.minTarget,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: Space.sm,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: Radii.chipRadius,
              border: Border.all(color: Accent.hairline),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    color: iconColor ?? Accent.primary,
                    size: 18,
                  ),
                  const SizedBox(width: Space.xs),
                ],
                Flexible(
                  child: Text(
                    text,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.metadataStyle(
                      size: 14,
                      weight: FontWeight.w600,
                      color: textColor ?? Accent.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (compact) {
      return SizedBox(
        width: Touch.minTarget,
        height: Touch.minTarget,
        child: inner,
      );
    }

    return inner;
  }
}
