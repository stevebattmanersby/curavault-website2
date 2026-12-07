import 'package:curavault_website/pages/website_policy_page.dart';
import 'package:curavault_website/site/route_link.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:curavault_website/pages/about_page.dart';
import 'package:curavault_website/pages/billing_return_page.dart';
import 'package:curavault_website/pages/contact_page.dart';
import 'package:curavault_website/pages/faq_page.dart';
import 'package:curavault_website/pages/features_page.dart';
import 'package:curavault_website/pages/family_page.dart';
import 'package:curavault_website/pages/home_page.dart';
import 'package:curavault_website/pages/how_it_works_page.dart';
import 'package:curavault_website/pages/login_page.dart';
import 'package:curavault_website/pages/pricing_page.dart';
import 'package:curavault_website/pages/password_reset_landing_page.dart';
import 'package:curavault_website/pages/security_privacy_page.dart';
import 'package:curavault_website/pages/support_page.dart';
import 'package:curavault_website/site/site_shell.dart';

class AppRouter {
  static final GoRouter router = createRouter();

  static GoRouter createRouter({String? initialLocation}) {
    Uri? pendingRecoveryUri;
    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        ShellRoute(
          builder: (context, state, child) => Title(
            title: AppRoutes.pageTitle(state.uri.path),
            color: const Color(0xFF102227),
            child: SiteShell(child: child),
          ),
          routes: [
            GoRoute(
              path: AppRoutes.company,
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('company')),
            ),
            GoRoute(
              path: AppRoutes.cookies,
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('cookies')),
            ),
            GoRoute(
              path: AppRoutes.medical,
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('medical')),
            ),
            GoRoute(
              path: AppRoutes.home,
              name: 'home',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: HomePage()),
            ),
            GoRoute(
              path: AppRoutes.about,
              name: 'about',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: AboutPage()),
            ),
            GoRoute(
              path: AppRoutes.family,
              name: 'family',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: FamilyPage()),
            ),
            GoRoute(
              path: AppRoutes.features,
              name: 'features',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: FeaturesPage()),
            ),
            GoRoute(
              path: AppRoutes.howItWorks,
              name: 'howItWorks',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: HowItWorksPage()),
            ),
            GoRoute(
              path: AppRoutes.pricing,
              name: 'pricing',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: PricingPage()),
            ),
            GoRoute(
              path: AppRoutes.security,
              name: 'security',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: SecurityPrivacyPage()),
            ),
            GoRoute(
              path: AppRoutes.faq,
              name: 'faq',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: FaqPage()),
            ),
            GoRoute(
              path: AppRoutes.support,
              name: 'support',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: SupportPage()),
            ),
            GoRoute(
              path: AppRoutes.contact,
              name: 'contact',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: ContactPage()),
            ),
            GoRoute(
              path: AppRoutes.privacy,
              name: 'privacy',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('privacy')),
            ),
            GoRoute(
              path: AppRoutes.deleteAccount,
              name: 'deleteAccount',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('rights')),
            ),
            GoRoute(
              path: AppRoutes.terms,
              name: 'terms',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('terms')),
            ),
            GoRoute(
              path: AppRoutes.dataRequest,
              name: 'dataRequest',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WebsitePolicyPage('rights')),
            ),
            GoRoute(
              path: AppRoutes.billingSuccess,
              name: 'billingSuccess',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: BillingReturnPage(state: BillingReturnState.success),
              ),
            ),
            GoRoute(
              path: AppRoutes.billingCancel,
              name: 'billingCancel',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: BillingReturnPage(state: BillingReturnState.cancel),
              ),
            ),
            GoRoute(
              path: AppRoutes.resetPassword,
              name: 'resetPassword',
              redirect: (context, state) {
                if (!state.uri.hasQuery && !state.uri.hasFragment) return null;
                // Keep recovery input out of the router's serialized history.
                pendingRecoveryUri = state.uri;
                return AppRoutes.resetPassword;
              },
              pageBuilder: (context, state) {
                final recoveryUri = pendingRecoveryUri ?? state.uri;
                pendingRecoveryUri = null;
                return NoTransitionPage(
                  child: PasswordResetLandingPage(recoveryUri: recoveryUri),
                );
              },
            ),
            GoRoute(
              path: AppRoutes.login,
              name: 'login',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: LoginPage()),
            ),
          ],
        ),
      ],
      errorPageBuilder: (context, state) => MaterialPage(
        child: Title(
          title: 'Page not found | CuraVault',
          color: const Color(0xFF102227),
          child: Scaffold(
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              'Page not found',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'The page you requested does not exist.',
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          RouteLink(
                            route: AppRoutes.home,
                            builder: (context, follow) => FilledButton(
                              autofocus: true,
                              onPressed: follow,
                              child: const Text('Go to Home'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppRoutes {
  static const String home = '/';
  static const String company = '/company';
  static const String cookies = '/cookies';
  static const String medical = '/medical-disclaimer';
  static const String about = '/about';
  static const String family = '/for-families';
  static const String features = '/features';
  static const String howItWorks = '/how-it-works';
  static const String pricing = '/pricing';
  static const String security = '/security';
  static const String faq = '/faq';
  static const String support = '/support';
  static const String contact = '/contact';
  static const String privacy = '/privacy';
  static const String deleteAccount = '/delete-account';
  static const String terms = '/terms';
  static const String dataRequest = '/data-request';
  static const String billingSuccess = '/billing/success';
  static const String billingCancel = '/billing/cancel';
  static const String resetPassword = '/reset-password';
  static const String login = '/login';

  static String pageTitle(String path) {
    final title = switch (path) {
      company => 'Company information',
      cookies => 'Cookie and Browser Storage Notice',
      medical => 'Medical Information Disclaimer',
      about => 'About',
      family => 'For families',
      features => 'Features',
      howItWorks => 'How it works',
      pricing => 'Pricing',
      security => 'Security and privacy',
      faq => 'Frequently asked questions',
      support => 'Support',
      contact => 'Contact',
      privacy => 'Website Privacy Notice',
      deleteAccount => 'Account deletion',
      terms => 'Website Terms of Use',
      dataRequest => 'Privacy requests',
      billingSuccess => 'Checkout return',
      billingCancel => 'Checkout interrupted',
      resetPassword => 'Reset password',
      login => 'Web account access',
      _ => 'Personal health records',
    };
    return '$title | CuraVault';
  }
}
