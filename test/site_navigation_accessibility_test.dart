import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/site_header.dart';
import 'package:curavault_website/site/site_link.dart';
import 'package:curavault_website/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('privacy, terms and the footer link to the company page',
      (tester) async {
    final router = AppRouter.createRouter(initialLocation: AppRoutes.privacy);
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    Finder companyLink({required bool inFooter}) => find.byWidgetPredicate(
          (widget) =>
              widget is SiteLink &&
              widget.route == AppRoutes.company &&
              widget.label == 'Company information' &&
              widget.compact == inFooter,
        );

    Future<void> checkCompanyLink({required bool inFooter}) async {
      final link = companyLink(inFooter: inFooter);
      if (inFooter) {
        await tester.scrollUntilVisible(link.hitTestable(), 150);
      } else {
        await tester.ensureVisible(link);
      }
      await tester.pumpAndSettle();
      await tester.tap(link.hitTestable());
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, AppRoutes.company);
      expect(find.textContaining('Registered office'), findsOneWidget);
      expect(find.textContaining('CRO 821462'), findsOneWidget);
    }

    await checkCompanyLink(inFooter: false);
    router.go(AppRoutes.terms);
    await tester.pumpAndSettle();
    await checkCompanyLink(inFooter: false);
    router.go(AppRoutes.dataRequest);
    await tester.pumpAndSettle();
    await checkCompanyLink(inFooter: true);
  });

  testWidgets(
      'the brand control exposes keyboard focus to assistive technology',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SiteHeader(
          activePath: AppRoutes.home,
          onLogoTap: () {},
          onNavTap: (_) {},
        ),
      ),
    ));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.bySemanticsLabel('CuraVault home')),
      matchesSemantics(
        label: 'CuraVault home',
        isLink: true,
        isFocusable: true,
        isFocused: true,
        hasEnabledState: true,
        isEnabled: true,
        hasFocusAction: true,
        hasTapAction: true,
      ),
    );
  });

  test('navigation text and filled-button colors meet 4.5:1 contrast', () {
    double contrast(Color first, Color second) {
      final values = [first.computeLuminance(), second.computeLuminance()]
        ..sort();
      return (values.last + 0.05) / (values.first + 0.05);
    }

    for (final theme in [lightTheme, darkTheme]) {
      final scheme = theme.colorScheme;
      expect(contrast(scheme.onSurface, scheme.surface),
          greaterThanOrEqualTo(4.5));
      expect(
          contrast(scheme.primary, scheme.surface), greaterThanOrEqualTo(4.5));
      expect(contrast(scheme.onPrimary, scheme.primary),
          greaterThanOrEqualTo(4.5));
    }
  });

  testWidgets('a navigation control activates from keyboard focus',
      (tester) async {
    var navigations = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SiteLink(
          label: 'Pricing',
          route: AppRoutes.pricing,
          isActive: true,
          onTap: () => navigations++,
        ),
      ),
    ));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.context, isNotNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(navigations, 1);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(navigations, 2);
  });

  testWidgets('compact menu works at 320 pixels with 200% text',
      (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final destinations = <String>[];

    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(2)),
        child: child!,
      ),
      home: Scaffold(
        body: SiteHeader(
          activePath: AppRoutes.home,
          onLogoTap: () {},
          onNavTap: destinations.add,
        ),
      ),
    ));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Close menu'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(destinations, [AppRoutes.home]);
    expect(tester.takeException(), isNull);
  });
}
