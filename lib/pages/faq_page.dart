import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/marketing_page.dart';
import 'package:curavault_website/site/widgets.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MarketingPage(
      title: 'FAQ',
      lead: 'Answers about CuraVault and what you can do on this website.',
      children: [
        const SizedBox(height: 6),
        const _FaqList(),
        const SizedBox(height: 18),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Still have questions?',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text('See the current status of the contact channel.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(height: 1.55)),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.go(AppRoutes.contact),
                child: const Text('Contact'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FaqList extends StatelessWidget {
  const _FaqList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        FaqItem(
          question: 'Is CuraVault a medical service?',
          answer:
              'No. CuraVault is intended as a personal document and record management tool. It does not diagnose conditions, recommend treatment, or replace professional advice.',
        ),
        SizedBox(height: 12),
        FaqItem(
          question: 'Where can I find privacy information?',
          answer:
              'The privacy and data request pages explain which information and channels are still pending.',
        ),
        SizedBox(height: 12),
        FaqItem(
          question: 'Is there a backend, login, or billing connected?',
          answer:
              'Registration, login, trial activation and checkout are unavailable on this marketing website.',
        ),
        SizedBox(height: 12),
        FaqItem(
          question: 'Can I request deletion of my account data?',
          answer:
              'See Account Deletion for the current status. You cannot submit a deletion request on this website.',
        ),
      ],
    );
  }
}
