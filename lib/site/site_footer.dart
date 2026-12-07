import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/site_link.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 32, 16, 32),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(
          alpha: isDark ? 0.36 : 0.22,
        ),
        border: Border(
          top: BorderSide(
            color: scheme.outline.withValues(alpha: isDark ? 0.45 : 0.18),
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 16,
                runSpacing: 10,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  _FooterColumn(
                    title: 'Product',
                    links: [
                      _FooterLink('Features', AppRoutes.features),
                      _FooterLink('For families', AppRoutes.family),
                      _FooterLink('About', AppRoutes.about),
                      _FooterLink('How it works', AppRoutes.howItWorks),
                      _FooterLink('Pricing', AppRoutes.pricing),
                      _FooterLink('Security & Privacy', AppRoutes.security),
                    ],
                  ),
                  _FooterColumn(
                    title: 'Help',
                    links: [
                      _FooterLink('FAQ', AppRoutes.faq),
                      _FooterLink('Support', AppRoutes.support),
                      _FooterLink('Contact', AppRoutes.contact),
                      _FooterLink('Account deletion', AppRoutes.deleteAccount),
                    ],
                  ),
                  _FooterColumn(
                    title: 'Legal',
                    links: [
                      _FooterLink('Privacy Policy', AppRoutes.privacy),
                      _FooterLink('Terms of Use', AppRoutes.terms),
                      _FooterLink(
                          'Cookies and browser storage', AppRoutes.cookies),
                      _FooterLink('Medical disclaimer', AppRoutes.medical),
                      _FooterLink('Company information', AppRoutes.company),
                      _FooterLink(
                        'Data requests / privacy rights',
                        AppRoutes.dataRequest,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'CuraVault helps you organise personal health records. For medical advice, speak to a healthcare professional.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(
                    '© ${DateTime.now().year} CuraVault. All rights reserved.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.65),
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({required this.title, required this.links});
  final String title;
  final List<_FooterLink> links;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          const SizedBox(height: 10),
          for (final link in links)
            SiteLink(
              label: link.label,
              compact: true,
              isActive: GoRouterState.of(context).uri.path == link.route,
              route: link.route,
            ),
        ],
      ),
    );
  }
}

class _FooterLink {
  const _FooterLink(this.label, this.route);
  final String label;
  final String route;
}
