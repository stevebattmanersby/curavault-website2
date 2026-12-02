import 'package:flutter/material.dart';
import 'package:curavault_website/site/marketing_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) => const MarketingPage(
        title: 'CuraVault Web',
        lead: 'CuraVault Web access is being prepared.',
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Journey(
                    title: 'Register',
                    detail:
                        'Create a new account. Registration is unavailable on this site.'),
                SizedBox(height: 16),
                _Journey(
                    title: 'Log in',
                    detail:
                        'Access an existing account. This site does not accept credentials.'),
                SizedBox(height: 16),
                _Journey(
                    title: 'Start a trial',
                    detail:
                        'Choose a trial after account access is available. There is no trial activation here.'),
                SizedBox(height: 16),
                _Journey(
                    title: 'Purchase a plan',
                    detail:
                        'Purchase through the signed-in consumer app once checkout is available. There is no checkout here.'),
              ],
            ),
          ),
        ],
      );
}

class _Journey extends StatelessWidget {
  const _Journey({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
              header: true,
              child:
                  Text(title, style: Theme.of(context).textTheme.titleMedium)),
          const SizedBox(height: 4),
          Text(detail),
        ],
      );
}
