import 'package:flutter/material.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/route_link.dart';
import 'package:curavault_website/site/site_link.dart';
import 'package:curavault_website/theme.dart';

class SiteHeader extends StatelessWidget {
  const SiteHeader({
    super.key,
    required this.activePath,
    required this.onLogoTap,
    required this.onNavTap,
  });

  final String activePath;
  final VoidCallback onLogoTap;
  final ValueChanged<String> onNavTap;

  static const _primaryNav = <_NavItem>[
    _NavItem('Features', AppRoutes.features),
    _NavItem('For families', AppRoutes.family),
    _NavItem('How it works', AppRoutes.howItWorks),
    _NavItem('Privacy', AppRoutes.security),
    _NavItem('Pricing', AppRoutes.pricing),
    _NavItem('About', AppRoutes.about),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final isCompact = width < 1024 * textScale;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: (isDark ? scheme.surfaceContainerHighest : scheme.surface)
            .withValues(alpha: isDark ? 0.72 : 0.92),
        border: Border(
            bottom: BorderSide(
                color: scheme.outline.withValues(alpha: isDark ? 0.70 : 0.16))),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1224),
              child: Row(
                children: [
                  Expanded(
                      child: Align(
                          alignment: Alignment.centerLeft,
                          child: _BrandMark(onTap: onLogoTap))),
                  if (!isCompact)
                    Expanded(
                      flex: 5,
                      child: Wrap(
                        alignment: WrapAlignment.end,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 10,
                        runSpacing: 4,
                        children: [
                          for (final item in _primaryNav)
                            SiteLink(
                              label: item.label,
                              isActive: activePath == item.route,
                              route: item.route,
                              onTap: () => onNavTap(item.route),
                            ),
                          RouteLink(
                              route: AppRoutes.contact,
                              onNavigate: () => onNavTap(AppRoutes.contact),
                              builder: (context, follow) => OutlinedButton(
                                    key: const ValueKey('site-header-contact'),
                                    onPressed: follow,
                                    child: const Text('Contact'),
                                  )),
                          RouteLink(
                              route: AppRoutes.login,
                              onNavigate: () => onNavTap(AppRoutes.login),
                              builder: (context, follow) => FilledButton.icon(
                                    key: const ValueKey('site-header-login'),
                                    onPressed: follow,
                                    icon: Icon(Icons.login_rounded,
                                        color: scheme.onPrimary),
                                    label: const Text('Account access'),
                                  )),
                        ],
                      ),
                    )
                  else
                    _MobileMenuButton(
                        activePath: activePath, onNavTap: onNavTap),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return RouteLink(
        route: AppRoutes.home,
        onNavigate: onTap,
        builder: (context, follow) => TextButton(
              isSemanticButton: null,
              onPressed: follow,
              style: TextButton.styleFrom(
                foregroundColor: scheme.onSurface,
                padding: const EdgeInsets.all(4),
              ).copyWith(
                side: WidgetStateProperty.resolveWith((states) => BorderSide(
                    color: states.contains(WidgetState.focused)
                        ? scheme.primary
                        : Colors.transparent,
                    width: 2)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: scheme.primary.withValues(alpha: 0.28)),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: Image.asset(
                        'assets/icons/curavault_logo.png',
                        key: const ValueKey('site-brand-logo'),
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CuraVault',
                            semanticsLabel: 'CuraVault home',
                            softWrap: true,
                            style: context.textStyles.titleMedium?.copyWith(
                                letterSpacing: -0.1,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ],
              ),
            ));
  }
}

class _MobileMenuButton extends StatelessWidget {
  const _MobileMenuButton({required this.activePath, required this.onNavTap});
  final String activePath;
  final ValueChanged<String> onNavTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IconButton(
      onPressed: () async {
        final route = await showModalBottomSheet<String>(
          context: context,
          showDragHandle: true,
          sheetAnimationStyle: MediaQuery.disableAnimationsOf(context)
              ? AnimationStyle.noAnimation
              : null,
          requestFocus: true,
          useSafeArea: true,
          isScrollControlled: true,
          backgroundColor: scheme.surfaceContainerHighest,
          builder: (context) => _MobileMenuSheet(activePath: activePath),
        );
        if (route != null && context.mounted) onNavTap(route);
      },
      icon: Icon(Icons.menu, color: scheme.onSurface),
      tooltip: 'Menu',
    );
  }
}

class _MobileMenuSheet extends StatelessWidget {
  const _MobileMenuSheet({required this.activePath});
  final String activePath;

  @override
  Widget build(BuildContext context) {
    final items = <_NavItem>[
      const _NavItem('Home', AppRoutes.home),
      ...SiteHeader._primaryNav,
      const _NavItem('Support', AppRoutes.support),
      const _NavItem('Contact', AppRoutes.contact),
      const _NavItem('Account access', AppRoutes.login),
      const _NavItem('Privacy Policy', AppRoutes.privacy),
    ];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                    child: Semantics(
                        header: true, child: const Text('Navigation'))),
                IconButton(
                  autofocus: true,
                  tooltip: 'Close menu',
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final item in items)
              _MobileMenuRow(
                key: ValueKey('mobile-nav-${item.route}'),
                label: item.label,
                route: item.route,
                isActive: activePath == item.route,
                isPrimary: item.route == AppRoutes.login,
                close: () => Navigator.of(context).pop(item.route),
              ),
          ],
        ),
      ),
    );
  }
}

class _MobileMenuRow extends StatelessWidget {
  const _MobileMenuRow(
      {super.key,
      required this.label,
      required this.isActive,
      required this.isPrimary,
      required this.route,
      required this.close});
  final String label;
  final bool isActive;
  final bool isPrimary;
  final String route;
  final VoidCallback close;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        selected: isActive ? true : null,
        child: RouteLink(
            route: route,
            onNavigate: close,
            builder: (context, follow) => TextButton(
                  isSemanticButton: null,
                  onPressed: follow,
                  style: TextButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    backgroundColor: isActive || isPrimary
                        ? scheme.primary.withValues(alpha: 0.10)
                        : scheme.surfaceContainerHighest,
                    foregroundColor:
                        isPrimary ? scheme.primary : scheme.onSurface,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.lg)),
                  ).copyWith(
                      side: WidgetStateProperty.resolveWith(
                          (states) => BorderSide(
                                color: states.contains(WidgetState.focused)
                                    ? scheme.primary
                                    : scheme.outlineVariant,
                                width: 2,
                              ))),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: isPrimary ? scheme.primary : null,
                                fontWeight: isPrimary ? FontWeight.w700 : null,
                              ),
                        ),
                      ),
                      Icon(
                        isPrimary ? Icons.login_rounded : Icons.chevron_right,
                        color: isPrimary
                            ? scheme.primary
                            : scheme.onSurface.withValues(alpha: 0.70),
                      ),
                    ],
                  ),
                )),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.route);
  final String label;
  final String route;
}
