import 'package:curavault_website/site/marketing_page.dart';
import 'package:curavault_website/theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  if (!kDebugMode) {
    throw UnsupportedError(
        'The commercial walkthrough requires a debug build.');
  }
  runApp(const CommercialWalkthrough());
}

class CommercialWalkthrough extends StatefulWidget {
  const CommercialWalkthrough({super.key});

  @override
  State<CommercialWalkthrough> createState() => _CommercialWalkthroughState();
}

enum _Interval { monthly, annual }

class _CommercialWalkthroughState extends State<CommercialWalkthrough> {
  _Interval _interval = _Interval.monthly;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CuraVault internal commercial walkthrough',
        theme: lightTheme,
        home: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: MarketingPage(
                title: 'Internal commercial walkthrough',
                lead: 'Development only. Prices, allowances and destinations '
                    'are pending the public catalog handoff.',
                children: [
                  Semantics(
                    header: true,
                    child: Text('Billing interval',
                        style: Theme.of(context).textTheme.titleLarge),
                  ),
                  Wrap(
                    spacing: 12,
                    children: [
                      for (final interval in _Interval.values)
                        ChoiceChip(
                          label: Text(interval == _Interval.monthly
                              ? 'Monthly'
                              : 'Annual'),
                          selected: _interval == interval,
                          onSelected: (_) =>
                              setState(() => _interval = interval),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(builder: (context, constraints) {
                    const gap = 16.0;
                    final columns = constraints.maxWidth >= 900 ? 3 : 1;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final plan in ['Starter', 'Plus', 'Family'])
                          SizedBox(
                            width:
                                (constraints.maxWidth - gap * (columns - 1)) /
                                    columns,
                            child: _WalkthroughSection(
                              title: plan,
                              details: [
                                _interval == _Interval.monthly
                                    ? 'Monthly price: pending'
                                    : 'Annual price: pending',
                                'Storage: pending',
                                'Monthly OCR pages: pending',
                                'Monthly AI credits: pending',
                                'Monthly Assistant questions: pending',
                              ],
                            ),
                          ),
                      ],
                    );
                  }),
                  const SizedBox(height: 16),
                  const _WalkthroughSection(
                    title: 'Add-ons',
                    details: [
                      'AI and Assistant allowances',
                      'Storage allowance',
                      'Amounts, prices and eligibility: pending',
                    ],
                  ),
                  const SizedBox(height: 16),
                  const _WalkthroughSection(
                    title: 'Account and subscription journeys',
                    details: [
                      'Registration: destination pending',
                      'Login: destination pending',
                      'Cardless trial: eligibility and availability pending',
                      'Purchase: destination pending',
                      'Downgrade and cancellation: guidance pending',
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}

class _WalkthroughSection extends StatelessWidget {
  const _WalkthroughSection({required this.title, required this.details});

  final String title;
  final List<String> details;

  @override
  Widget build(BuildContext context) => SectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: Theme.of(context).textTheme.titleLarge),
            ),
            const SizedBox(height: 8),
            for (final detail in details)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(detail),
              ),
          ],
        ),
      );
}
