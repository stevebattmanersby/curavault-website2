import 'package:flutter/material.dart';
import 'package:curavault_website/site/route_link.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) => MarketingPage(
        title: 'Contact',
        lead:
            'A monitored contact channel has yet to be verified for this website.',
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                    'There is no message form here. Keep personal and health information out of public channels.'),
                const SizedBox(height: 12),
                RouteLink(
                    route: AppRoutes.support,
                    builder: (context, follow) => TextButton(
                          isSemanticButton: null,
                          onPressed: follow,
                          child: const Text('View support information'),
                        )),
                RouteLink(
                    route: AppRoutes.dataRequest,
                    builder: (context, follow) => TextButton(
                          isSemanticButton: null,
                          onPressed: follow,
                          child: const Text('View privacy request information'),
                        )),
              ],
            ),
          ),
        ],
      );
}
