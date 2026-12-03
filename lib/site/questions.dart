import 'package:flutter/material.dart';

class CommonQuestions extends StatelessWidget {
  const CommonQuestions({super.key, this.extended = false});
  final bool extended;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (question, answer) in [
            (
              'What can I keep in CuraVault?',
              'Keep copies of referral letters, results and other medical documents you want to find again.'
            ),
            (
              'Can I organise records for someone else?',
              'Separate profiles help you organise records by person. Make sure you have permission to manage someone else’s information.'
            ),
            (
              'Can CuraVault give medical advice?',
              'CuraVault helps you organise information. For advice, diagnosis or treatment, speak to a qualified healthcare professional.'
            ),
            if (extended) ...[
              (
                'Can I sign up or buy a plan here?',
                'Account registration, trial activation and purchase are currently unavailable on this website.'
              ),
              (
                'Where can I find privacy and deletion information?',
                'Use the Privacy Policy and Account deletion links at the bottom of the site to see the current options.'
              ),
            ],
          ])
            ExpansionTile(
              expansionAnimationStyle: MediaQuery.disableAnimationsOf(context)
                  ? AnimationStyle.noAnimation
                  : null,
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(bottom: 16),
              expandedAlignment: Alignment.centerLeft,
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              shape: const Border(bottom: BorderSide(color: Color(0xFFACB9AD))),
              collapsedShape:
                  const Border(bottom: BorderSide(color: Color(0xFFACB9AD))),
              title: Text(question,
                  style: Theme.of(context).textTheme.titleMedium),
              children: [
                Text(answer,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(height: 1.5))
              ],
            ),
        ],
      );
}
