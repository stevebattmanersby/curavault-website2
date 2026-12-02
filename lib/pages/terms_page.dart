import 'package:flutter/material.dart';
import 'package:curavault_website/site/marketing_page.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) => const MarketingPage(
        title: 'Terms pending',
        lead: 'The reviewed CuraVault terms are pending publication.',
        children: [
          SectionCard(
            child: Text(
                'This website provides product information. Account registration, trial activation and checkout are unavailable here.'),
          ),
        ],
      );
}
