import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';
import 'package:curavault_website/site/widgets.dart';

class SecurityPrivacyPage extends StatelessWidget {
  const SecurityPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MarketingPage(
      title: 'Security & Privacy',
      lead:
          'Security and privacy information for the marketing website. Consumer service disclosures are pending verification.',
      children: [
        LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth >= 980 ? 2 : 1;
            return _SecurityGrid(
              columns: cols,
              children: const [
                FeatureTile(
                  icon: Icons.shield_outlined,
                  title: 'Security-minded approach',
                  body: 'Product security disclosures are pending review.',
                ),
                FeatureTile(
                  icon: Icons.visibility_off_outlined,
                  title: 'Website privacy',
                  body:
                      'This marketing website has no contact or privacy request form.',
                ),
                FeatureTile(
                  icon: Icons.manage_accounts_outlined,
                  title: 'Privacy requests',
                  body: 'See which privacy request channels are available.',
                ),
                FeatureTile(
                  icon: Icons.policy_outlined,
                  title: 'Policy clarity',
                  body:
                      'The reviewed consumer privacy notice and terms are pending.',
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Privacy information',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'Read the status of the privacy notice and verified contact channel.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.72),
                    height: 1.55),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  OutlinedButton(
                    onPressed: () => context.go(AppRoutes.privacy),
                    child: const Text('Privacy Policy'),
                  ),
                  OutlinedButton(
                    onPressed: () => context.go(AppRoutes.dataRequest),
                    child: const Text('Data requests'),
                  ),
                  FilledButton(
                    onPressed: () => context.go(AppRoutes.contact),
                    child: const Text('Contact'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SecurityGrid extends StatelessWidget {
  const _SecurityGrid({required this.columns, required this.children});
  final int columns;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final gap = 14.0;
    if (columns <= 1) {
      return Column(
        children: [
          for (final child in children) ...[
            child,
            const SizedBox(height: 14),
          ],
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, c) {
        final w = (c.maxWidth - gap) / 2;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children) SizedBox(width: w, child: child),
          ],
        );
      },
    );
  }
}
