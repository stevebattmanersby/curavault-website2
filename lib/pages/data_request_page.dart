import 'package:flutter/material.dart';
import 'package:curavault_website/site/route_link.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';

class DataRequestPage extends StatelessWidget {
  const DataRequestPage({super.key});

  @override
  Widget build(BuildContext context) => MarketingPage(
        title: 'Privacy requests',
        lead:
            'Access, correction, export and deletion requests cannot be submitted on this website.',
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                    'The website is awaiting a verified channel for privacy requests. Keep identity documents, account details and health information private.'),
                const SizedBox(height: 12),
                RouteLink(
                    route: AppRoutes.deleteAccount,
                    builder: (context, follow) => TextButton(
                          isSemanticButton: null,
                          onPressed: follow,
                          child: const Text('Account deletion information'),
                        )),
              ],
            ),
          ),
        ],
      );
}
