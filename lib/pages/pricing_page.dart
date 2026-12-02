import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';

class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

  @override
  Widget build(BuildContext context) => MarketingPage(
        title: 'Pricing',
        lead: 'Plan details and pricing are being finalised.',
        children: [
          LayoutBuilder(builder: (context, constraints) {
            const gap = 16.0;
            final columns = constraints.maxWidth >= 900
                ? 3
                : constraints.maxWidth >= 560
                    ? 2
                    : 1;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final name in ['Starter', 'Plus', 'Family'])
                  SizedBox(
                    width:
                        (constraints.maxWidth - gap * (columns - 1)) / columns,
                    child: SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Semantics(
                              header: true,
                              child: Text(name,
                                  style:
                                      Theme.of(context).textTheme.titleLarge)),
                          const SizedBox(height: 8),
                          const Text('To be confirmed'),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          }),
          const SizedBox(height: 20),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                    'You cannot start a trial or purchase a plan on this website.'),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => context.go(AppRoutes.login),
                  child: const Text('View account access options'),
                ),
              ],
            ),
          ),
        ],
      );
}
