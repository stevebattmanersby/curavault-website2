import 'package:flutter/material.dart';
import 'package:curavault_website/site/route_link.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';
import 'package:url_launcher/link.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  static const _emailAddress = 'support@curavault.app';

  @override
  Widget build(BuildContext context) => MarketingPage(
        title: 'Contact',
        lead:
            'Email CuraVault for website support, privacy questions or to exercise your data rights.',
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                    'You can contact us even if you cannot sign in. Please keep passwords, recovery codes and medical records out of email.'),
                Link(
                  uri: Uri(scheme: 'mailto', path: _emailAddress),
                  builder: (context, follow) => TextButton(
                    isSemanticButton: null,
                    onPressed: follow,
                    child: const Text(_emailAddress),
                  ),
                ),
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
