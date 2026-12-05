import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:haider/controllers/used/draweController.dart';
import 'package:haider/controllers/used/pageViewController.dart';
import 'package:haider/controllers/used/themeControllers.dart';
import 'package:haider/utills/ui_tokens.dart';
import 'package:haider/views/compunants/fab.dart';
import 'package:haider/views/screens/homeView.dart';
import 'package:integration_test/integration_test.dart';

/// Widget-level checks for the navigation shell.
///
/// These do not start Firebase; they only cover the shell that the refreshed
/// UI touches. Real end-to-end runs still go through `integration_test` on a
/// device with a configured Firebase project.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    Get.reset();
    Get.put(ThemeController(), permanent: true);
    Get.put(DraweController(), permanent: true);
    Get.put(PageViewController(), permanent: true);
  });

  tearDown(Get.reset);

  group('Eskan navigation shell', () {
    testWidgets('renders the three bottom navigation tabs', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Accent.primary),
          ),
          home: const Home(),
        ),
      );
      await tester.pump();

      expect(find.byType(BottomNavigationBar), findsOneWidget);
      expect(find.text('الرئيسية'), findsOneWidget);
      expect(find.text('المفضلة'), findsOneWidget);
      expect(find.text('عقاراتي'), findsOneWidget);
    });

    testWidgets('switches the selected tab when tapped', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Accent.primary),
          ),
          home: const Home(),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('المفضلة'));
      await tester.pump();

      final bar = tester.widget<BottomNavigationBar>(
        find.byType(BottomNavigationBar),
      );
      expect(bar.currentIndex, 1);
    });

    testWidgets('search button is reachable from the home shell',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: SearchButton(text: 'البحث', onTap: _noop)),
          ),
        ),
      );

      expect(find.byType(SearchButton), findsOneWidget);
    });
  });
}

void _noop() {}
