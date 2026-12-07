import 'dart:ui' show SemanticsRole;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/site_footer.dart';
import 'package:curavault_website/site/site_header.dart';
import 'package:curavault_website/theme.dart';

/// Shared marketing layout: responsive header + footer + scrollable body.
class SiteShell extends StatefulWidget {
  const SiteShell({super.key, required this.child});
  final Widget child;

  @override
  State<SiteShell> createState() => _SiteShellState();
}

class _SiteShellState extends State<SiteShell> {
  final ScrollController _scrollController = ScrollController();
  final FocusNode _pageFocus = FocusNode(debugLabel: 'Page content');
  String? _currentPath;

  @override
  void dispose() {
    _pageFocus.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _scrollController.jumpTo(0);
      return;
    }
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    if (_currentPath != null && _currentPath != path) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _currentPath != path) return;
        if (_scrollController.hasClients) _scrollController.jumpTo(0);
        _pageFocus.requestFocus();
      });
    }
    _currentPath = path;
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: SiteHeader(
              activePath: path,
              onLogoTap: () {
                if (GoRouterState.of(context).uri.path == AppRoutes.home) {
                  _scrollToTop();
                } else {
                  context.go(AppRoutes.home);
                }
              },
              onNavTap: (route) {
                if (route == GoRouterState.of(context).uri.path) {
                  _scrollToTop();
                  return;
                }
                context.go(route);
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Focus(
              focusNode: _pageFocus,
              skipTraversal: true,
              includeSemantics: false,
              child: Builder(
                builder: (context) => Semantics(
                  container: true,
                  explicitChildNodes: true,
                  role: SemanticsRole.main,
                  label: 'Page content',
                  focusable: true,
                  focused: Focus.of(context).hasPrimaryFocus,
                  child: widget.child,
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxl)),
          if (MediaQuery.sizeOf(context).width < 700)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: _scrollToTop,
                    icon: const Icon(Icons.arrow_upward),
                    label: const Text('Back to top'),
                  ),
                ),
              ),
            ),
          const SliverToBoxAdapter(child: SiteFooter()),
        ],
      ),
    );
  }
}
