import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';

class AccountDeletionPage extends StatelessWidget {
  const AccountDeletionPage({super.key});

  @override
  Widget build(BuildContext context) => MarketingPage(
        title: 'Account deletion',
        lead:
            'This website cannot receive or confirm account deletion requests.',
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                    'The verified request channel and deletion instructions are pending. Keep account identifiers and medical documents private.'),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => context.go(AppRoutes.dataRequest),
                  child: const Text('Privacy request information'),
                ),
              ],
            ),
          ),
        ],
      );
}
