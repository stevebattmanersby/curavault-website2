import 'package:flutter/material.dart';

import 'package:curavault_website/site/route_link.dart';
import 'package:curavault_website/theme.dart';

class SiteLink extends StatelessWidget {
  const SiteLink({
    super.key,
    required this.label,
    required this.route,
    this.onTap,
    this.isActive = false,
    this.compact = false,
  });

  final String label;
  final String route;
  final VoidCallback? onTap;
  final bool isActive;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      selected: isActive ? true : null,
      child: RouteLink(
        route: route,
        onNavigate: onTap,
        builder: (context, follow) => TextButton(
          isSemanticButton: null,
          onPressed: follow,
          style: TextButton.styleFrom(
            foregroundColor: isActive ? scheme.primary : scheme.onSurface,
            minimumSize: compact ? const Size(44, 44) : const Size(48, 48),
            padding: EdgeInsets.symmetric(horizontal: compact ? 4 : 12),
            textStyle: (compact
                    ? context.textStyles.bodySmall
                    : context.textStyles.labelLarge)
                ?.copyWith(
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600),
          ).copyWith(
            side: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.focused)
                  ? BorderSide(color: scheme.primary, width: 2)
                  : const BorderSide(color: Colors.transparent, width: 2),
            ),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
