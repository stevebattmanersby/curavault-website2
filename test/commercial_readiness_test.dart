import 'dart:ui' show SemanticsRole, Tristate;

import 'package:curavault_website/nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:url_launcher/link.dart';

void main() {
  Future<void> pumpRoute(WidgetTester tester, String path,
      {TransitionBuilder? builder}) async {
    final router = AppRouter.createRouter(initialLocation: path);
    addTearDown(router.dispose);
    await tester
        .pumpWidget(MaterialApp.router(routerConfig: router, builder: builder));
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

  testWidgets('the mail link remains visible at 320 pixels with 200% text',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpRoute(tester, AppRoutes.contact, builder: (context, child) {
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(2)),
        child: child!,
      );
    });

    final link = find.widgetWithText(TextButton, 'support@curavault.app');
    await tester.ensureVisible(link);
    await tester.pumpAndSettle();
    expect(link.hitTestable(), findsOneWidget);
    final bounds = tester.getRect(link);
    expect(bounds.left, greaterThanOrEqualTo(0));
    expect(bounds.right, lessThanOrEqualTo(320));
    expect(tester.takeException(), isNull);
  });

  for (final route in [
    AppRoutes.support,
    AppRoutes.privacy,
    AppRoutes.terms,
    AppRoutes.dataRequest,
    AppRoutes.deleteAccount,
  ]) {
    testWidgets('$route leads to the website contact without sending mail',
        (tester) async {
      await pumpRoute(tester, route);
      final contact = find.text('Contact CuraVault');
      await tester.ensureVisible(contact);
      await tester.tap(contact);
      await tester.pumpAndSettle();

      final email = tester.widget<Link>(find.byType(Link));
      expect(email.uri, Uri.parse('mailto:support@curavault.app'));
      expect(find.byType(Form), findsNothing);
    });
  }

  for (final width in [320.0, 390.0, 768.0, 1400.0]) {
    testWidgets(
        'planned prices switch intervals without purchase controls at $width',
        (tester) async {
      tester.view.physicalSize = Size(width, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await pumpRoute(tester, AppRoutes.pricing, builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(width == 320 ? 2 : 1),
          ),
          child: child!,
        );
      });
      expect(find.text('Planned launch pricing'), findsOneWidget);
      expect(find.textContaining('The new plans and trial are upcoming'),
          findsOneWidget);
      expect(find.textContaining('compared with 12 monthly payments'),
          findsNothing);
      for (final text in [
        'Starter',
        'Plus',
        'Family',
        'Free',
        '€3.99 per month',
        '€7.99 per month',
        '€1.99 per month',
        '€0.99 per month'
      ]) {
        expect(find.text(text), findsOneWidget);
      }
      final radioTiles =
          find.byWidgetPredicate((widget) => widget is RadioListTile);
      final annual =
          find.ancestor(of: find.text('Annual'), matching: radioTiles);
      final monthly =
          find.ancestor(of: find.text('Monthly'), matching: radioTiles);
      expect(tester.widget<RadioListTile>(monthly).selected, isTrue);
      await tester.ensureVisible(annual);
      await tester.pumpAndSettle();
      await tester.tap(annual);
      await tester.pumpAndSettle();
      expect(tester.widget<RadioListTile>(annual).selected, isTrue);
      for (final text in [
        'Free',
        '€39.99 per year',
        '€79.99 per year',
        '€19.99 per year',
        '€9.99 per year'
      ]) {
        expect(find.text(text), findsOneWidget);
      }
      for (final saving in ['€7.89', '€15.89', '€3.89', '€1.89']) {
        expect(find.text('Save $saving compared with 12 monthly payments.'),
            findsOneWidget);
      }
      expect(find.textContaining('compared with 12 monthly payments'),
          findsNWidgets(4));
      for (final text in [
        'Buy now',
        'Subscribe',
        'Start free trial',
        '€3.99 per month'
      ]) {
        expect(find.text(text), findsNothing);
      }
      await tester.ensureVisible(monthly);
      await tester.pumpAndSettle();
      await tester.tap(monthly);
      await tester.pumpAndSettle();
      expect(find.text('€3.99 per month'), findsOneWidget);
      expect(find.textContaining('compared with 12 monthly payments'),
          findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('approved pricing allowances, boosts and trial terms are visible',
      (tester) async {
    await pumpRoute(tester, AppRoutes.pricing);
    expect(find.text('1 profile · Per account', findRichText: true),
        findsNWidgets(2));
    for (final text in [
      'Up to 6 profiles · Per account',
      '250 MB · Included storage',
      '2 GB · Included storage',
      '10 GB · Included storage',
      '25 · OCR pages each month',
      '200 · OCR pages each month',
      '500 · OCR pages each month',
      '20 · General AI credits each month',
      '200 · General AI credits each month',
      '400 · General AI credits each month',
      '5 · Health Assistant questions each month',
      '100 · Health Assistant questions each month',
      '250 · Health Assistant questions each month',
      '100 · Additional general AI credits each month',
      '50 · Additional Health Assistant questions each month',
      '5 GB · Additional account storage',
    ]) {
      expect(find.text(text, findRichText: true), findsOneWidget);
    }
    expect(find.textContaining('Planned for Plus and Family accounts'),
        findsOneWidget);
    expect(find.textContaining('no card required'), findsOneWidget);
    expect(find.textContaining('without an automatic charge'), findsOneWidget);
  });

  testWidgets('pricing preserves the production account landing',
      (tester) async {
    await pumpRoute(tester, AppRoutes.pricing);
    final access = find.text('View account access options');
    await tester.ensureVisible(access);
    await tester.tap(access);
    await tester.pumpAndSettle();
    expect(find.text('CuraVault Web'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'Page content');
    final landmark = tester.getSemantics(find.bySemanticsLabel('Page content'));
    final semantics = landmark.getSemanticsData();
    expect(semantics.role, SemanticsRole.main);
    expect(semantics.flagsCollection.isFocused, Tristate.isTrue);
    expect(semantics.label, 'Page content');
    expect(
        find.text('CuraVault Web access is being prepared.'), findsOneWidget);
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
