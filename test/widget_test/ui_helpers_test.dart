import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haider/utills/ui_helpers.dart';
import 'package:haider/utills/ui_tokens.dart';

void main() {
  group('formatPrice', () {
    test('formats a whole number with the Egyptian pound symbol', () {
      final formatted = formatPrice('5000');

      expect(formatted, contains('ج.م'));
      expect(formatted, isNot(equals('-')));
      // Grouping separators differ by locale numbering system, so check that
      // the digits survived instead of matching an exact separator character.
      expect(formatted.replaceAll(RegExp(r'[^0-9٠-٩]'), '').isNotEmpty, isTrue);
    });

    test('returns a dash for null, empty or blank input', () {
      expect(formatPrice(null), '-');
      expect(formatPrice(''), '-');
      expect(formatPrice('   '), '-');
    });

    test('passes through non-numeric values unchanged', () {
      expect(formatPrice('قابل للتفاوض'), 'قابل للتفاوض');
    });
  });

  group('formatMetric', () {
    test('adds the unit to numeric values', () {
      expect(formatMetric('150'), contains('م²'));
    });

    test('returns a dash for empty input', () {
      expect(formatMetric(null), '-');
      expect(formatMetric('  '), '-');
    });
  });

  group('formatNumber', () {
    test('formats without decorative decimals', () {
      expect(formatNumber(150).contains('.'), isFalse);
    });
  });

  group('tokens', () {
    test('accent and surfaces are defined', () {
      expect(Accent.primary, const Color(0xFF00658D));
      expect(Accent.hairline, isNotNull);
      expect(AppSurface.card, isNotNull);
      expect(AppSurface.variant, isNotNull);
    });

    test('spacing scale increases monotonically', () {
      expect(Space.xxs < Space.xs, isTrue);
      expect(Space.xs < Space.sm, isTrue);
      expect(Space.sm < Space.md, isTrue);
      expect(Space.md < Space.lg, isTrue);
      expect(Space.lg < Space.xl, isTrue);
      expect(Space.xl < Space.xxl, isTrue);
    });

    test('minimum touch target is at least 44 logical pixels', () {
      expect(Touch.minTarget >= 44, isTrue);
    });
  });
}
