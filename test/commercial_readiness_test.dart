import 'package:curavault_website/pages/contact_page.dart';
import 'package:curavault_website/pages/data_request_page.dart';
import 'package:curavault_website/pages/pricing_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final isContact in [true, false]) {
    testWidgets(
        '${isContact ? 'Contact' : 'Privacy'} form does not log personal input',
        (tester) async {
      final logs = <String>[];
      final oldPrint = debugPrint;
      debugPrint = (String? message, {int? wrapWidth}) {
        if (message != null) logs.add(message);
      };
      addTearDown(() => debugPrint = oldPrint);
      tester.view.physicalSize = const Size(1400, 1300);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: SingleChildScrollView(
          child: isContact ? const ContactPage() : const DataRequestPage(),
        )),
      ));
      await tester.enterText(
          find.widgetWithText(TextField, 'Email'), 'synthetic@example.invalid');
      if (isContact) {
        await tester.enterText(
            find.widgetWithText(TextField, 'Name'), 'Synthetic Name');
      }
      await tester.tap(find.text(isContact ? 'Submit' : 'Submit request'));
      await tester.pump();
      debugPrint = oldPrint;
      expect(logs.join(' '), isNot(contains('synthetic@example.invalid')));
      expect(logs.join(' '), isNot(contains('Synthetic Name')));
      expect(
          find.textContaining(
              'No ${isContact ? 'message' : 'request'} was actually sent.'),
          findsOneWidget);
    });
  }
  for (final width in [390.0, 1400.0]) {
    testWidgets('pricing shows no example prices at width $width',
        (tester) async {
      tester.view.physicalSize = Size(width, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const MaterialApp(
          home: Scaffold(
        body: SingleChildScrollView(child: PricingPage()),
      )));
      expect(find.text('To be confirmed'), findsNWidgets(3));
      for (final name in ['Starter', 'Plus', 'Family']) {
        expect(find.text(name), findsOneWidget);
      }
      expect(find.text('Care'), findsNothing);
      expect(find.text('Plan features to be confirmed'), findsNWidgets(3));
      expect(find.text('Recommended'), findsNothing);
      expect(find.textContaining('15%'), findsNothing);
      expect(find.textContaining(r'$6'), findsNothing);
      expect(find.textContaining(r'$12'), findsNothing);
      await tester.tap(find.text('Monthly'));
      await tester.pumpAndSettle();
      expect(find.text('To be confirmed'), findsNWidgets(3));
      expect(tester.takeException(), isNull);
    });
  }
}
