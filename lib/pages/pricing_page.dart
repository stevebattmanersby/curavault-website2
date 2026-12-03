import 'package:flutter/material.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';

class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
              vertical: 57,
              child: EditorialCopy(
                hero: true,
                title: 'Pricing',
                body: 'Public plan details and pricing are being finalised.',
                action: EditorialAction(
                    'View account access options', AppRoutes.login,
                    quiet: true),
              )),
          EditorialSection(fill: sage, vertical: 38, child: PlanComparison()),
          EditorialSection(
              child: Wrap(spacing: 12, runSpacing: 8, children: [
            EditorialAction('FAQ', AppRoutes.faq, quiet: true),
            EditorialAction('Contact', AppRoutes.contact, quiet: true),
          ])),
        ],
      );
}

class PlanComparison extends StatefulWidget {
  const PlanComparison({super.key});

  @override
  State<PlanComparison> createState() => _PlanComparisonState();
}

class _PlanComparisonState extends State<PlanComparison> {
  bool annual = false;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(spacing: 10, runSpacing: 8, children: [
            ChoiceChip(
                label: const Text('Monthly'),
                selected: !annual,
                onSelected: (_) => setState(() => annual = false)),
            ChoiceChip(
                label: const Text('Annual'),
                selected: annual,
                onSelected: (_) => setState(() => annual = true)),
          ]),
          const SizedBox(height: 18),
          Text(annual ? 'Annual pricing' : 'Monthly pricing',
              style: Theme.of(context).textTheme.titleLarge),
          const Text('To be confirmed'),
        ],
      );
}
