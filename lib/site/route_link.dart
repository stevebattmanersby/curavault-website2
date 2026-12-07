import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/link.dart';

class RouteLink extends StatelessWidget {
  const RouteLink({
    super.key,
    required this.route,
    required this.builder,
    this.onNavigate,
  });

  final String route;
  final Widget Function(BuildContext, VoidCallback) builder;
  final VoidCallback? onNavigate;

  @override
  Widget build(BuildContext context) {
    final uri = Uri.parse(route);
    if (kIsWeb) {
      return MergeSemantics(
          child: Link(
        uri: uri,
        builder: (context, followLink) =>
            builder(context, onNavigate ?? followLink!),
      ));
    }
    return MergeSemantics(
        child: Semantics(
      link: true,
      linkUrl: uri,
      child: builder(context, () {
        (onNavigate ?? () => context.go(route))();
      }),
    ));
  }
}
