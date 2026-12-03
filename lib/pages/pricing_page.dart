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
                body: 'Pricing details are pending confirmation.',
                action: EditorialAction(
                    'View account access options', AppRoutes.login,
                    quiet: true),
              )),
          EditorialSection(
              child: Wrap(spacing: 12, runSpacing: 8, children: [
            EditorialAction('FAQ', AppRoutes.faq, quiet: true),
            EditorialAction('Contact', AppRoutes.contact, quiet: true),
          ])),
        ],
      );
}
