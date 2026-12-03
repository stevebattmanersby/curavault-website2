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
                body:
                    'From the first few documents to the records you manage for your family. Plan details and pricing are being finalised.',
                action: EditorialAction(
                    'View account access options', AppRoutes.login,
                    quiet: true),
              )),
          EditorialSection(fill: sage, vertical: 38, child: PlanComparison()),
          EditorialSection(
              child: EditorialCopy(
            title: 'What’s included?',
            body:
                'Each plan will list document storage and separate monthly allowances for pages converted to text, AI credits and Assistant questions. Plan details are pending. Trials and purchases are currently unavailable on this website.',
          )),
        ],
      );
}

class PlanComparison extends StatefulWidget {
  const PlanComparison({super.key, this.reviewDetails});
  final List<PlanReviewDetails>? reviewDetails;

  @override
  State<PlanComparison> createState() => _PlanComparisonState();
}

class PlanReviewDetails {
  const PlanReviewDetails(this.monthly, this.annual, this.storage, this.ocr,
      this.ai, this.assistant);
  final String monthly;
  final String annual;
  final String storage;
  final int ocr;
  final int ai;
  final int assistant;
}

class _PlanComparisonState extends State<PlanComparison> {
  bool annual = false;

  @override
  Widget build(BuildContext context) {
    const plans = [
      ('Starter', 'For the essential records you want close at hand.'),
      ('Plus', 'For a growing personal health record.'),
      ('Family', 'For the records you help manage at home.'),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
      LayoutBuilder(builder: (context, box) {
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final columns = box.maxWidth >= 740 * scale ? 3 : 1;
        const gap = 28.0;
        return Wrap(spacing: gap, runSpacing: 18, children: [
          for (var i = 0; i < plans.length; i++)
            SizedBox(
              width: (box.maxWidth - gap * (columns - 1)) / columns,
              child: Semantics(
                  container: true,
                  explicitChildNodes: true,
                  child: _PlanColumn(
                      name: plans[i].$1,
                      description: plans[i].$2,
                      interval: annual ? 'Annual' : 'Monthly',
                      review: widget.reviewDetails?[i])),
            ),
        ]);
      }),
    ]);
  }
}

class _PlanColumn extends StatelessWidget {
  const _PlanColumn(
      {required this.name,
      required this.description,
      required this.interval,
      required this.review});
  final String name;
  final String description;
  final String interval;
  final PlanReviewDetails? review;

  @override
  Widget build(BuildContext context) {
    final details = review;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Divider(),
      EditorialHeading(name),
      const SizedBox(height: 8),
      Text(description),
      const SizedBox(height: 15),
      Text('$interval price', style: Theme.of(context).textTheme.labelLarge),
      Text(
          details == null
              ? 'To be confirmed'
              : (interval == 'Annual' ? details.annual : details.monthly),
          style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      if (details != null)
        for (final (label, value) in [
          ('Document storage', details.storage),
          ('Pages converted to text (OCR) per month', details.ocr),
          ('AI credits per month', details.ai),
          ('Assistant questions per month', details.assistant),
        ])
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text('$label · $value'),
          ),
    ]);
  }
}
