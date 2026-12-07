import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';
import 'package:curavault_website/theme.dart';
import 'package:flutter/material.dart';

enum _BillingInterval {
  monthly('Monthly'),
  annual('Annual');

  const _BillingInterval(this.label);

  final String label;
}

class _LaunchPrice {
  const _LaunchPrice(this.monthlyCents, this.annualCents);

  final int monthlyCents;
  final int annualCents;

  String forInterval(_BillingInterval interval) => switch (interval) {
        _BillingInterval.monthly => '${_euros(monthlyCents)} per month',
        _BillingInterval.annual => '${_euros(annualCents)} per year',
      };

  String get annualSaving => _euros(12 * monthlyCents - annualCents);

  static String _euros(int cents) =>
      '€${cents ~/ 100}.${(cents % 100).toString().padLeft(2, '0')}';
}

const _plans = [
  (
    name: 'Starter',
    price: null,
    storage: '250 MB',
    profiles: '1 profile',
    ocr: 25,
    ai: 20,
    assistant: 5
  ),
  (
    name: 'Plus',
    price: _LaunchPrice(399, 3999),
    storage: '2 GB',
    profiles: '1 profile',
    ocr: 200,
    ai: 200,
    assistant: 100
  ),
  (
    name: 'Family',
    price: _LaunchPrice(799, 7999),
    storage: '10 GB',
    profiles: 'Up to 6 profiles',
    ocr: 500,
    ai: 400,
    assistant: 250
  ),
];

class PricingPage extends StatefulWidget {
  const PricingPage({super.key});

  @override
  State<PricingPage> createState() => _PricingPageState();
}

class _PricingPageState extends State<PricingPage> {
  _BillingInterval _interval = _BillingInterval.monthly;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final intervalWidth = 144 * MediaQuery.textScalerOf(context).scale(16) / 16;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const EditorialSection(
          fill: sage,
          vertical: 48,
          child: EditorialCopy(
            hero: true,
            title: 'Planned launch pricing',
            body:
                'Compare the planned prices, allowances and optional boosts for CuraVault. The new plans and trial are upcoming. Existing customers can continue to use their current account.',
            action: EditorialAction(
              'View account access options',
              AppRoutes.login,
              quiet: true,
            ),
          ),
        ),
        EditorialSection(
          vertical: 38,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EditorialHeading('Compare plans'),
              const SizedBox(height: 16),
              const Text(
                  'Storage and usage allowances are shared across the account. Text recognition (OCR), general AI credits and Health Assistant questions each have a separate monthly limit.'),
              const SizedBox(height: 20),
              Semantics(
                container: true,
                label: 'Price display interval',
                child: RadioGroup<_BillingInterval>(
                  groupValue: _interval,
                  onChanged: (interval) {
                    if (interval != null) setState(() => _interval = interval);
                  },
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      for (final interval in _BillingInterval.values)
                        SizedBox(
                          width: intervalWidth,
                          child: RadioListTile<_BillingInterval>(
                            value: interval,
                            title: Text(interval.label),
                            selected: _interval == interval,
                            selectedTileColor: sage,
                            tileColor: CuraVaultColors.surface,
                            shape: RoundedRectangleBorder(
                              side:
                                  BorderSide(color: theme.colorScheme.outline),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 6),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _PriceCards(
                minimumCardWidth: 250,
                children: [
                  for (final plan in _plans)
                    _PriceCard(
                      name: plan.name,
                      price: plan.price,
                      interval: _interval,
                      details: [
                        (label: 'Per account', value: plan.profiles),
                        (label: 'Included storage', value: plan.storage),
                        (label: 'OCR pages each month', value: '${plan.ocr}'),
                        (
                          label: 'General AI credits each month',
                          value: '${plan.ai}'
                        ),
                        (
                          label: 'Health Assistant questions each month',
                          value: '${plan.assistant}'
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
        EditorialSection(
          fill: blush,
          vertical: 40,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EditorialHeading('Optional boosts'),
              const SizedBox(height: 12),
              const Text(
                  'Planned for Plus and Family accounts. These boosts add to the account allowance. OCR keeps its own monthly limit.'),
              const SizedBox(height: 20),
              _PriceCards(
                minimumCardWidth: 300,
                children: [
                  _PriceCard(
                    name: 'AI Boost',
                    price: const _LaunchPrice(199, 1999),
                    interval: _interval,
                    details: const [
                      (
                        label: 'Additional general AI credits each month',
                        value: '100'
                      ),
                      (
                        label:
                            'Additional Health Assistant questions each month',
                        value: '50'
                      ),
                    ],
                  ),
                  _PriceCard(
                    name: 'Storage Boost',
                    price: const _LaunchPrice(99, 999),
                    interval: _interval,
                    details: const [
                      (label: 'Additional account storage', value: '5 GB')
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const EditorialSection(
          vertical: 48,
          child: EditorialSplit(
            copy: EditorialCopy(
              title: 'A planned 30-day trial',
              body:
                  'The planned trial gives eligible customers one 30-day trial of Plus or Family, with the selected plan’s allowances and no card required. Reminders are planned for seven days and one day before expiry. Accounts then move to Starter without an automatic charge.',
            ),
            visual: EditorialCopy(
              title: 'Keep access to your records',
              body:
                  'The planned move to Starter keeps existing records and profiles accessible, including editing, downloading and deleting records. Starter limits apply to new uploads and additional profiles. Expiry itself won’t delete records.',
              action: EditorialAction('Ask us about pricing', AppRoutes.contact,
                  quiet: true),
            ),
          ),
        ),
      ],
    );
  }
}

class _PriceCards extends StatelessWidget {
  const _PriceCards({required this.minimumCardWidth, required this.children});

  final double minimumCardWidth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, box) {
          const gap = 16.0;
          final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
          final rowWidth = children.length * minimumCardWidth * scale +
              (children.length - 1) * gap;
          if (box.maxWidth < rowWidth) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: gap,
              children: children,
            );
          }
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: gap,
              children: [for (final child in children) Expanded(child: child)],
            ),
          );
        },
      );
}

class _PriceCard extends StatelessWidget {
  const _PriceCard({
    required this.name,
    required this.price,
    required this.interval,
    required this.details,
  });

  final String name;
  final _LaunchPrice? price;
  final _BillingInterval interval;
  final List<({String label, String value})> details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final offer = price;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: CuraVaultColors.surface,
          border: Border.all(color: CuraVaultColors.outline),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                headingLevel: 3,
                child: Text(name, style: theme.textTheme.titleLarge),
              ),
              const SizedBox(height: 8),
              Text(
                offer?.forInterval(interval) ?? 'Free',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: forest,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (interval == _BillingInterval.annual && offer != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'Save ${offer.annualSaving} compared with 12 monthly payments.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              const SizedBox(height: 14),
              for (final detail in details) ...[
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  child: Text.rich(TextSpan(children: [
                    TextSpan(
                      text: detail.value,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    TextSpan(text: ' · ${detail.label}'),
                  ])),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
