import 'package:flutter/material.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';

class HowItWorksPage extends StatelessWidget {
  const HowItWorksPage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
              child: EditorialSplit(
            copy: EditorialCopy(
                hero: true,
                title: 'A place for the papers you keep looking for',
                body:
                    'Start with one letter or result. Add other documents when you need them and keep each person’s records in their own profile.'),
            visual: LifestylePhoto('individual',
                'A woman checking her phone beside a document folder at home'),
          )),
          EditorialSection(
              fill: sage,
              child: EditorialSplit(
                copy: EditorialCopy(
                    title: 'From paper to prepared',
                    body:
                        'Three steps to build a record you can use at your next appointment.'),
                visual: EditorialRows(organisationSteps),
              )),
          EditorialSection(
            child: EditorialCopy(
                title: 'What would help at your next appointment?',
                body:
                    'A recent result, a list of medicines or an older referral can be a good place to start.',
                action: EditorialAction('Explore plans', AppRoutes.pricing)),
          ),
        ],
      );
}
