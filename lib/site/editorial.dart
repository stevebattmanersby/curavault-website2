import 'package:flutter/material.dart';
import 'package:curavault_website/site/route_link.dart';

const cream = Color(0xFFFAF6EE);
const sage = Color(0xFFE1E9DD);
const blush = Color(0xFFF4E4D6);
const forest = Color(0xFF193E34);

class EditorialSection extends StatelessWidget {
  const EditorialSection(
      {super.key, required this.child, this.fill, this.vertical = 64});
  final Widget child;
  final Color? fill;
  final double vertical;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, box) {
          final wide = box.maxWidth >= 768;
          return ColoredBox(
            color: fill ?? Colors.transparent,
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: wide ? 40 : 22,
                  vertical: wide ? vertical : vertical * .68),
              child: Center(
                  child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: SizedBox(width: double.infinity, child: child),
              )),
            ),
          );
        },
      );
}

class EditorialSplit extends StatelessWidget {
  const EditorialSplit(
      {super.key,
      required this.copy,
      required this.visual,
      this.imageFirst = false,
      this.breakpoint = 760});
  final Widget copy;
  final Widget visual;
  final bool imageFirst;
  final double breakpoint;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        if (box.maxWidth < breakpoint * scale) {
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                copy,
                const SizedBox(height: 26),
                visual,
              ]);
        }
        final words = Expanded(flex: 9, child: copy);
        final image = Expanded(flex: 11, child: visual);
        return Row(children: [
          imageFirst ? image : words,
          const SizedBox(width: 56),
          imageFirst ? words : image,
        ]);
      });
}

class EditorialHeading extends StatelessWidget {
  const EditorialHeading(this.text, {super.key, this.hero = false});
  final String text;
  final bool hero;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final size = hero
            ? (box.maxWidth * .135).clamp(34.0, 68.0)
            : (box.maxWidth * .088).clamp(28.0, 47.0);
        return Semantics(
          header: true,
          headingLevel: hero ? 1 : 2,
          child: Text(text,
              style: TextStyle(
                fontFamily: 'Fraunces',
                fontSize: size,
                height: 1.04,
                letterSpacing: -size * .042,
                color: forest,
                fontWeight: FontWeight.w400,
              )),
        );
      });
}

class EditorialCopy extends StatelessWidget {
  const EditorialCopy(
      {super.key,
      required this.title,
      required this.body,
      this.action,
      this.hero = false});
  final String title;
  final String body;
  final Widget? action;
  final bool hero;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          EditorialHeading(title, hero: hero),
          const SizedBox(height: 16),
          ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 565),
              child: Text(body,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: hero ? 18 : 16,
                        height: 1.55,
                      ))),
          if (action != null) ...[const SizedBox(height: 21), action!],
        ],
      );
}

class EditorialAction extends StatelessWidget {
  const EditorialAction(this.label, this.route,
      {super.key, this.quiet = false});
  final String label;
  final String route;
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    final focusColour = Theme.of(context).colorScheme.onSurface;
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
      side: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.focused)
              ? BorderSide(color: quiet ? focusColour : Colors.white, width: 2)
              : null),
    );
    return RouteLink(
        route: route,
        builder: (context, follow) => quiet
            ? TextButton(
                isSemanticButton: null,
                onPressed: follow,
                style: style,
                child: Text(label))
            : FilledButton(
                onPressed: follow, style: style, child: Text(label)));
  }
}

class LifestylePhoto extends StatelessWidget {
  const LifestylePhoto(this.name, this.description,
      {super.key, this.ratio = 1.48, this.arch = false});
  final String name;
  final String description;
  final double ratio;
  final bool arch;

  @override
  Widget build(BuildContext context) => AspectRatio(
        aspectRatio: ratio,
        child: ClipRRect(
          borderRadius: arch
              ? const BorderRadius.only(
                  topLeft: Radius.circular(120),
                  topRight: Radius.circular(120),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18))
              : BorderRadius.circular(20),
          child: LayoutBuilder(builder: (context, box) {
            final size = box.maxWidth <= 440 ? 640 : 1200;
            return Image.asset('assets/marketing/$name-$size.webp',
                fit: BoxFit.cover,
                semanticLabel: description,
                errorBuilder: (context, error, stack) =>
                    const ColoredBox(color: sage));
          }),
        ),
      );
}

class EditorialRows extends StatelessWidget {
  const EditorialRows(this.items, {super.key});
  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (title, body) in items) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 17),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                        header: true,
                        child: Text(title,
                            style: Theme.of(context).textTheme.titleLarge)),
                    const SizedBox(height: 6),
                    Text(body,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(height: 1.5)),
                  ]),
            ),
          ],
          const Divider(height: 1),
        ],
      );
}

const organisationSteps = [
  (
    'Bring your papers together',
    'Add referrals, results and letters as they arrive.'
  ),
  (
    'Keep a record for each person',
    'Organise documents by profile so everyone’s information is easier to find.'
  ),
  (
    'Get ready for what’s next',
    'Look back at earlier records and gather the documents you want to take to an appointment.'
  ),
];
