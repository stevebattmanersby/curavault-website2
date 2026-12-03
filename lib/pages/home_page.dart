import 'package:flutter/material.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';
import 'package:curavault_website/site/questions.dart';
import 'package:curavault_website/site/product_preview.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
              vertical: 49,
              child: EditorialSplit(
                breakpoint: 690,
                copy: EditorialCopy(
                  hero: true,
                  title: 'Your health.\nYour family.\nAll together.',
                  body:
                      'A simpler way to organise your health information, feel prepared and support the people you care about.',
                  action: Wrap(spacing: 10, runSpacing: 8, children: [
                    EditorialAction('See how it works', AppRoutes.howItWorks),
                    EditorialAction('Explore plans', AppRoutes.pricing,
                        quiet: true),
                  ]),
                ),
                visual: LifestylePhoto('hero',
                    'A mother and daughter laughing together at their kitchen table',
                    arch: true, ratio: 1.25),
              )),
          EditorialSection(
              fill: sage,
              vertical: 43,
              child: EditorialCopy(
                title: 'Less searching before an appointment',
                body:
                    'A referral in your inbox. A result in a drawer. A date you’re trying to remember. CuraVault brings the pieces together so you can spend less time looking for them.',
              )),
          EditorialSection(
              child: EditorialSplit(
            copy: EditorialCopy(
                title: 'Start with one document',
                body:
                    'You can start with the papers you reach for most and build up your record over time.'),
            visual: EditorialRows(organisationSteps),
          )),
          EditorialSection(
              fill: blush,
              child: EditorialSplit(
                imageFirst: true,
                copy: EditorialCopy(
                    title: 'A little easier to look after each other',
                    body:
                        'Keep your own records together and help the people you care for prepare for appointments. Separate profiles make it easier to find the right information for the right person.',
                    action: EditorialAction(
                        'Explore family records', AppRoutes.family)),
                visual: LifestylePhoto('family',
                    'An older woman and her adult son looking at a laptop together'),
              )),
          EditorialSection(child: _ProductStory()),
          EditorialSection(fill: blush, vertical: 43, child: ProductPreview()),
          EditorialSection(
              fill: sage,
              vertical: 52,
              child: EditorialSplit(
                copy: EditorialCopy(
                    title: 'Your records deserve care',
                    body:
                        'Only upload records you have permission to manage. Keep your sign-in details private and share copies with people you choose.',
                    action: EditorialAction(
                        'Read about privacy', AppRoutes.security)),
                visual: EditorialCopy(
                    title: 'You choose what to keep',
                    body:
                        'Keep the documents that matter to you. Find information about access, privacy requests and account deletion before getting started.'),
              )),
          EditorialSection(
              vertical: 54,
              child: EditorialSplit(
                copy: EditorialCopy(
                    title: 'A plan for your household',
                    body:
                        'CuraVault is preparing three plans for different record-keeping needs.',
                    action: EditorialAction(
                        'Compare the plans', AppRoutes.pricing)),
                visual: EditorialRows([
                  ('Starter', 'Start with your essential records.'),
                  ('Plus', 'For a growing personal health record.'),
                  ('Family', 'For the health paperwork you manage together.'),
                ]),
              )),
          EditorialSection(
              fill: faqFill,
              child: EditorialSplit(
                copy: EditorialCopy(
                    title: 'A few common questions',
                    body:
                        'Find out what belongs in CuraVault and what you can do on this website.',
                    action: EditorialAction('All questions', AppRoutes.faq,
                        quiet: true)),
                visual: CommonQuestions(),
              )),
          EditorialSection(
              fill: sage,
              child: EditorialCopy(
                title: 'Make the next appointment a little easier',
                body:
                    'Start by thinking of the one document you always end up looking for.',
                action: EditorialAction(
                    'Get to know CuraVault', AppRoutes.howItWorks),
              )),
        ],
      );
}

const faqFill = Color(0xFFF2EEE5);

class _ProductStory extends StatelessWidget {
  const _ProductStory();

  @override
  Widget build(BuildContext context) => const EditorialSplit(
        copy: EditorialCopy(
            title: 'Find the details that matter',
            body:
                'Bring past letters, medication records and vaccination details into the same conversation. Where available, AI can help you understand a document. Always check the original.',
            action:
                EditorialAction('See what CuraVault does', AppRoutes.features)),
        visual: LifestylePhoto('individual',
            'A woman checking her phone beside a document folder at home'),
      );
}
