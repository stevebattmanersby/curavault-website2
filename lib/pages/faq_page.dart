import 'package:flutter/material.dart';
import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/editorial.dart';
import 'package:curavault_website/site/questions.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) => const EditorialSection(
        child: EditorialSplit(
          copy: EditorialCopy(
              hero: true,
              title: 'Frequently asked questions',
              body:
                  'Answers about CuraVault and what you can do on this website.',
              action: EditorialAction('Get help', AppRoutes.support)),
          visual: CommonQuestions(extended: true),
        ),
      );
}
