import 'package:flutter/material.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
              child: EditorialSplit(
            copy: EditorialCopy(
                hero: true,
                title: 'About CuraVault',
                body:
                    'CuraVault is built around a practical idea. Finding a letter, checking a date or helping someone prepare for an appointment should be easier.'),
            visual: LifestylePhoto('family',
                'An older woman and her adult son looking at a laptop together'),
          )),
          EditorialSection(
              fill: sage,
              child: EditorialCopy(
                title: 'More room for the conversation',
                body:
                    'We focus on helping people organise their health documents and find them at the right moment. Clinical advice and decisions belong with your healthcare team.',
                action: EditorialAction(
                    'Explore how it works', AppRoutes.howItWorks),
              )),
        ],
      );
}
