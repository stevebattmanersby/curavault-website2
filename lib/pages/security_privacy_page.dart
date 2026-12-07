import 'package:flutter/material.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';

class SecurityPrivacyPage extends StatelessWidget {
  const SecurityPrivacyPage({super.key});

  @override
  Widget build(BuildContext context) => const EditorialSection(
        child: EditorialSplit(
          copy: EditorialCopy(
              hero: true,
              title: 'Security and privacy',
              body:
                  'Health information is personal. Find out what this website collects and how to make a privacy request.',
              action: Wrap(spacing: 8, runSpacing: 8, children: [
                EditorialAction('Website Privacy Notice', AppRoutes.privacy),
                EditorialAction('Privacy requests', AppRoutes.dataRequest,
                    quiet: true),
              ])),
          visual: EditorialRows([
            (
              'On this website',
              'There is no contact or privacy request form. Please keep personal records and account details out of website enquiries.'
            ),
            (
              'When managing records',
              'Use your own account, protect your sign-in details and only manage another person’s records with their permission.'
            ),
            (
              'Consumer service information',
              'Website policies cover this site. Application use and purchases are covered separately.'
            ),
          ]),
        ),
      );
}
