import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:team4_group_project/main.dart';
import 'package:integration_test/integration_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:team4_group_project/firebase_options.dart';
import 'package:provider/provider.dart';
import 'package:team4_group_project/providers/app_providers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Flutter App Test', () {
    testWidgets('tap on the create event button, and verify create event page is open', (
      tester,
    ) async {

      // Initialize Firebase
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // load app widget with providers
      await tester.pumpWidget(
        MultiProvider(
          providers: appProviders,
          child: const MyApp(),
        ),
      );
      await tester.pumpAndSettle();

      // open create event page and wait for actions to finish
      final fab = find.byKey(const ValueKey('create_event'));
      await tester.tap(fab);
      await tester.pumpAndSettle();

      // verify the test ends up on the create event page
      expect(find.text('Create Event'), findsWidgets);
      expect(find.text('Title'), findsOneWidget);
      expect(find.text('Pick Date'), findsOneWidget);

    });
  });
}
