import 'dart:ui' show SemanticsRole, Tristate;

import 'package:curavault_website/nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpRoute(WidgetTester tester, String path) async {
    final router = AppRouter.createRouter(initialLocation: path);
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
  }

  for (final route in [
    AppRoutes.contact,
    AppRoutes.dataRequest,
    AppRoutes.deleteAccount
  ]) {
    testWidgets('$route provides information without collecting a request',
        (tester) async {
      await pumpRoute(tester, route);
      expect(find.byType(TextField), findsNothing);
      expect(find.byType(Form), findsNothing);
      expect(find.textContaining('Submit'), findsNothing);
    });
  }

  for (final width in [390.0, 768.0, 1400.0]) {
    testWidgets(
        'pricing shows no example prices or purchase controls at $width',
        (tester) async {
      tester.view.physicalSize = Size(width, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await pumpRoute(tester, AppRoutes.pricing);
      expect(find.text('To be confirmed'), findsNWidgets(3));
      for (final name in ['Starter', 'Plus', 'Family']) {
        expect(find.text(name), findsOneWidget);
      }
      for (final text in ['Care', 'Recommended', 'Buy now']) {
        expect(find.text(text), findsNothing);
      }
      expect(find.text('Monthly'), findsOneWidget);
      expect(find.text('Annual'), findsOneWidget);
      await tester.tap(find.text('Annual'));
      await tester.pumpAndSettle();
      expect(find.text('Annual price'), findsNWidgets(3));
      expect(find.textContaining('€'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('pricing links to distinct non-executable account options',
      (tester) async {
    await pumpRoute(tester, AppRoutes.pricing);
    final access = find.text('View account access options');
    await tester.ensureVisible(access);
    await tester.tap(access);
    await tester.pumpAndSettle();
    expect(find.text('CuraVault Web'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
    expect(find.text('Start a trial'), findsOneWidget);
    expect(find.text('Purchase a plan'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'Page content');
    final landmark = tester.getSemantics(find.bySemanticsLabel('Page content'));
    final semantics = landmark.getSemanticsData();
    expect(semantics.role, SemanticsRole.main);
    expect(semantics.flagsCollection.isFocused, Tristate.isTrue);
    expect(semantics.label, 'Page content');
    expect(find.bySemanticsLabel('Purchase a plan'), findsOneWidget);
    expect(
        find.byWidgetPredicate((widget) =>
            widget is Title &&
            widget.title == 'Web account access | CuraVault'),
        findsOneWidget);
  });

  testWidgets('unknown routes offer a keyboard-focusable way home',
      (tester) async {
    await pumpRoute(tester, '/not-a-page?private=synthetic');
    expect(find.text('Page not found'), findsOneWidget);
    expect(find.textContaining('synthetic'), findsNothing);
    final home = find.widgetWithText(FilledButton, 'Go to Home');
    expect(tester.widget<FilledButton>(home).autofocus, isTrue);
    await tester.tap(home);
    await tester.pumpAndSettle();
    expect(find.text('Page not found'), findsNothing);
  });
}
