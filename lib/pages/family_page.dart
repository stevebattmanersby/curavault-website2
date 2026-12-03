import 'package:flutter/material.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';

class FamilyPage extends StatelessWidget {
  const FamilyPage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
              child: EditorialSplit(
            breakpoint: 690,
            copy: EditorialCopy(
                hero: true,
                title: 'For the people you care for',
                body:
                    'Keep your own records to hand and help a parent, partner or child get ready for their next appointment.',
                action:
                    EditorialAction('See how it works', AppRoutes.howItWorks)),
            visual: LifestylePhoto('family',
                'An older woman and her adult son looking at a laptop together'),
          )),
          EditorialSection(
              fill: sage,
              child: EditorialSplit(
                copy: EditorialCopy(
                    title: 'Give each person’s records a place',
                    body:
                        'Separate profiles help you find the right letter or result when someone needs it.'),
                visual: EditorialRows([
                  (
                    'Documents by person',
                    'Keep reports, letters and results in the right profile.'
                  ),
                  (
                    'Health history',
                    'Look back at past records when preparing for appointments.'
                  ),
                  (
                    'Medications and vaccinations',
                    'Keep a record you can refer to when someone asks what you take or when you were vaccinated.'
                  ),
                  (
                    'Helping a parent prepare',
                    'Gather the records they want to bring so they can decide what to discuss.'
                  ),
                ]),
              )),
          EditorialSection(
            child: EditorialCopy(
                title: 'Looking after someone else’s records?',
                body:
                    'Make sure you have their permission before adding documents. Only share the records needed for the conversation.',
                action:
                    EditorialAction('Read about privacy', AppRoutes.security)),
          ),
        ],
      );
}
