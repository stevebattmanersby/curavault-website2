import 'package:flutter/material.dart';
import 'package:curavault_website/site/marketing_page.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) => const MarketingPage(
        title: 'Privacy notice pending',
        lead: 'The reviewed privacy notice is pending publication.',
        children: [
          SectionCard(
            child: Text(
                'This marketing site has no contact or privacy request form. The notice and verified request channel must be in place before commercial release.'),
          ),
        ],
      );
}
