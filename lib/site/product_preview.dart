import 'package:flutter/material.dart';

import 'package:curavault_website/site/editorial.dart';

class ProductPreview extends StatelessWidget {
  const ProductPreview({super.key});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EditorialHeading('A look inside CuraVault'),
          const SizedBox(height: 12),
          const Text(
              'Document entry on a phone and the desktop import workspace. Both examples use sample data.'),
          const SizedBox(height: 22),
          const _DeviceExamples(),
        ],
      );
}

class _DeviceExamples extends StatelessWidget {
  const _DeviceExamples();

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final desktop = _AppScreenshot(
          asset: 'app-desktop.webp',
          caption: 'Desktop · Import documents',
          description:
              'Desktop import screen showing processing status for sample documents',
          ratio: 1050 / 690,
        );
        final phone = _AppScreenshot(
          asset: 'app-phone.webp',
          caption: 'Phone · Add a document',
          description:
              'Phone document entry screen with a sample appointment letter ready to save',
          ratio: 390 / 844,
        );
        if (box.maxWidth < 620) {
          return Column(children: [
            Center(
                child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 240),
              child: phone,
            )),
            const SizedBox(height: 24),
            desktop,
          ]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 4, child: desktop),
            const SizedBox(width: 27),
            Expanded(
                child: Center(
                    child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 210),
              child: phone,
            ))),
          ],
        );
      });
}

class _AppScreenshot extends StatelessWidget {
  const _AppScreenshot(
      {required this.asset,
      required this.caption,
      required this.description,
      required this.ratio});
  final String asset;
  final String caption;
  final String description;
  final double ratio;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
                color: forest, borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AspectRatio(
                  aspectRatio: ratio,
                  child: Image.asset('assets/marketing/$asset',
                      semanticLabel: description, fit: BoxFit.contain),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(caption, style: Theme.of(context).textTheme.labelLarge),
        ],
      );
}
