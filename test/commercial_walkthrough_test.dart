import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../tool/commercial_walkthrough.dart';

void main() {
  for (final width in [320.0, 768.0, 1400.0]) {
    testWidgets('catalog walkthrough gates commercial values at $width',
        (tester) async {
      tester.view.physicalSize = Size(width, 1200);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(const CommercialWalkthrough());
      expect(find.text('Monthly price: pending'), findsNWidgets(3));
      final annual = find.widgetWithText(ChoiceChip, 'Annual');
      await tester.ensureVisible(annual);
      await tester.tap(annual);
      await tester.pumpAndSettle();
      expect(find.text('Annual price: pending'), findsNWidgets(3));
      expect(find.text('Monthly OCR pages: pending'), findsNWidgets(3));
      expect(find.text('Monthly AI credits: pending'), findsNWidgets(3));
      expect(
          find.text('Monthly Assistant questions: pending'), findsNWidgets(3));
      expect(find.text('Purchase: destination pending'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(find.byType(FilledButton), findsNothing);
      expect(find.textContaining('€'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
