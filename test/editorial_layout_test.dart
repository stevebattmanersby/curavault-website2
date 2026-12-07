import 'package:curavault_website/nav.dart';
import 'package:curavault_website/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final width in [320.0, 375.0, 768.0, 1024.0, 1440.0]) {
    testWidgets('Editorial routes fit at ${width.toInt()}px and doubled text',
        (tester) async {
      final semantics = tester.ensureSemantics();
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 900);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      final router = AppRouter.createRouter(initialLocation: AppRoutes.home);
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(
        routerConfig: router,
        theme: lightTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(2),
            disableAnimations: true,
          ),
          child: child!,
        ),
      ));

      try {
        for (final route in [
          AppRoutes.home,
          AppRoutes.features,
          AppRoutes.family,
          AppRoutes.about,
          AppRoutes.howItWorks,
          AppRoutes.pricing,
          AppRoutes.security,
          AppRoutes.support,
          AppRoutes.faq,
          AppRoutes.contact,
          AppRoutes.company,
          AppRoutes.privacy,
          AppRoutes.terms,
          AppRoutes.cookies,
          AppRoutes.medical,
          AppRoutes.dataRequest,
          AppRoutes.deleteAccount,
        ]) {
          router.go(route);
          await tester.pumpAndSettle();
          expect(find.bySemanticsLabel('Page content'), findsOneWidget);
          expect(tester.takeException(), isNull, reason: route);
        }
      } finally {
        semantics.dispose();
      }
    });
  }
}
