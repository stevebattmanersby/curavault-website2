import 'package:flutter/material.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';
import 'package:curavault_website/site/product_preview.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
            child: EditorialSplit(
              breakpoint: 690,
              copy: EditorialCopy(
                hero: true,
                title: 'Find the details that matter',
                body:
                    'Keep letters, results and health records together so they’re easier to find when a question comes up.',
                action:
                    EditorialAction('See how it works', AppRoutes.howItWorks),
              ),
              visual: LifestylePhoto('individual',
                  'A woman checking her phone beside a document folder at home'),
            ),
          ),
          EditorialSection(
            fill: sage,
            child: EditorialSplit(
              copy: EditorialCopy(
                title: 'Ready for the next conversation',
                body:
                    'Start with the records you already use. Build up your health history as new documents arrive.',
                action: EditorialAction(
                    'Explore family records', AppRoutes.family,
                    quiet: true),
              ),
              visual: EditorialRows([
                (
                  'Find your documents',
                  'Add referrals, letters and results to the profile they belong to.'
                ),
                (
                  'Look back at your health history',
                  'Find earlier documents, medication records and vaccination details before an appointment.'
                ),
                (
                  'Get help with unfamiliar wording',
                  'Where available, AI can help explain wording in a document. Check details against the original and ask a healthcare professional about decisions.'
                ),
              ]),
            ),
          ),
          EditorialSection(fill: blush, child: ProductPreview()),
        ],
      );
}
