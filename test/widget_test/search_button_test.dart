import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:haider/utills/ui_tokens.dart';
import 'package:haider/views/compunants/fab.dart';

void main() {
  group('SearchButton', () {
    testWidgets('renders its text and icon', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SearchButton(
              text: 'اختبار',
              icon: Icons.search,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('اختبار'), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SearchButton(
              text: 'بحث',
              icon: Icons.search,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(InkWell).first);
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('meets the minimum touch target height', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SearchButton(text: 'بحث', onTap: () {}),
          ),
        ),
      );

      final size = tester.getSize(find.byType(SearchButton));
      expect(size.height >= Touch.minTarget, isTrue);
    });

    testWidgets('uses the brand accent for the label', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SearchButton(text: 'بحث', onTap: () {}),
          ),
        ),
      );

      final text = tester.widget<Text>(find.text('بحث'));
      expect(text.style?.color, Accent.primary);
    });

    testWidgets('exposes an accessible label', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SearchButton(
              text: 'بحث',
              semanticsLabel: 'بحث عن عقارات',
              onTap: () {},
            ),
          ),
        ),
      );

      final semantics = tester.widgetList<Semantics>(
        find.byType(Semantics),
      );
      expect(
        semantics.any((node) => node.properties.label == 'بحث عن عقارات'),
        isTrue,
      );
    });
  });
}
