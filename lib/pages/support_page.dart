import 'package:flutter/material.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';
import 'package:curavault_website/site/questions.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) => const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          EditorialSection(
              child: EditorialSplit(
            copy: EditorialCopy(
                hero: true,
                title: 'Support',
                body:
                    'Find help with records, account access and privacy. A monitored support channel has yet to be verified for this website.',
                action: EditorialAction(
                    'View contact availability', AppRoutes.contact)),
            visual: CommonQuestions(extended: true),
          )),
          EditorialSection(
              fill: sage,
              child: EditorialCopy(
                title: 'Looking for account or privacy information?',
                body:
                    'Check the options available for account access, managing your records or making a privacy request.',
                action: Wrap(spacing: 12, runSpacing: 8, children: [
                  EditorialAction('FAQ', AppRoutes.faq, quiet: true),
                  EditorialAction('Web access', AppRoutes.login),
                  EditorialAction('Privacy requests', AppRoutes.dataRequest,
                      quiet: true),
                  EditorialAction('Account deletion', AppRoutes.deleteAccount,
                      quiet: true),
                ]),
              )),
        ],
      );
}
