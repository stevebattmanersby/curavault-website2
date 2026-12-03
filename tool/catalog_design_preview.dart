import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:curavault_website/pages/pricing_page.dart';
import 'package:curavault_website/site/editorial.dart';
import 'package:curavault_website/theme.dart';

const _catalogSource = String.fromEnvironment('CURAVAULT_REVIEW_CATALOG');

void main() {
  if (!kDebugMode) {
    throw UnsupportedError('Build this review entry point in debug mode.');
  }
  final catalog = _readCatalog(_catalogSource);
  final plans = catalog['plans'] as List<Object?>;
  final boosts =
      (catalog['boosts'] as List<Object?>).cast<Map<String, dynamic>>();
  final trial = catalog['trial'] as Map<String, dynamic>;

  runApp(MaterialApp(
    title: 'CuraVault internal pricing design',
    debugShowCheckedModeBanner: false,
    theme: lightTheme,
    home: Scaffold(
        body: SingleChildScrollView(
            child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EditorialSection(
            vertical: 36,
            child: EditorialCopy(
              hero: true,
              title: 'Internal pricing design',
              body:
                  'Owner review only. Catalog ${catalog['catalog_version']} supplies the design figures. Runtime availability and customer display are pending.',
            )),
        EditorialSection(
            fill: sage,
            vertical: 36,
            child: PlanComparison(reviewDetails: [
              for (final plan in plans.cast<Map<String, dynamic>>())
                PlanReviewDetails(
                  _eur(plan['monthly_cents'] as int),
                  _eur(plan['annual_cents'] as int),
                  _storage(plan['storage'] as Map<String, dynamic>),
                  plan['ocr_pages'] as int,
                  plan['ai_credits'] as int,
                  plan['assistant_questions'] as int,
                ),
            ])),
        EditorialSection(
            child: EditorialRows([
          (
            'Allowances',
            catalog['allowance_scope'] as String,
          ),
          for (final boost in boosts) _boostRow(boost),
          (
            '${trial['days']}-day trial direction',
            'Planned for ${_planLabels(trial['eligible_plans'] as List<Object?>)}. '
                '${trial['card_required'] == false ? 'No card required. ' : ''}'
                '${trial['automatic_charge'] == false ? 'No automatic charge. ' : ''}'
                '${catalog['downgrade']}',
          ),
          (
            'Before customer display',
            'Verify tax, limits, lifecycle language, availability and account destinations.'
          ),
        ])),
      ],
    ))),
  ));
}

Map<String, dynamic> _readCatalog(String input) {
  if (input.isEmpty) {
    throw StateError(
        'Supply the reviewed local catalog via --dart-define-from-file.');
  }
  final catalog = jsonDecode(input) as Map<String, dynamic>;
  final plans = catalog['plans'] as List<Object?>;
  final ids = plans.cast<Map<String, dynamic>>().map((p) => p['id']);
  if (catalog['schema_version'] != '1.0.0' ||
      catalog['status'] != 'internal_review_only' ||
      catalog['customer_facing_use'] != 'not_approved' ||
      catalog['currency'] != 'EUR' ||
      catalog['price_unit'] != 'minor_unit_cents' ||
      !listEquals(ids.toList(), ['starter', 'plus', 'family'])) {
    throw const FormatException(
        'Unsupported internal commercial review catalog.');
  }
  return catalog;
}

String _eur(int cents) => '€${(cents / 100).toStringAsFixed(2)}';

String _storage(Map<String, dynamic> label) =>
    '${label['amount']} ${label['unit']}';

String _planLabels(List<Object?> ids) => ids
    .map((id) => switch (id) {
          'starter' => 'Starter',
          'plus' => 'Plus',
          'family' => 'Family',
          _ => throw const FormatException('Unknown catalog plan.'),
        })
    .join(' and ');

(String, String) _boostRow(Map<String, dynamic> boost) {
  final prices =
      '${_eur(boost['monthly_cents'] as int)} monthly or ${_eur(boost['annual_cents'] as int)} annually.';
  final eligible = _planLabels(boost['eligible_plans'] as List<Object?>);
  return switch (boost['id']) {
    'ai' => (
        'AI add-on · $eligible',
        '$prices Adds ${boost['monthly_increment']['ai_credits']} AI credits '
            'and ${boost['monthly_increment']['assistant_questions']} Assistant questions each month.'
      ),
    'storage' => (
        'Storage add-on · $eligible',
        '$prices Adds ${_storage(boost['increment']['storage'] as Map<String, dynamic>)} of storage.'
      ),
    _ => throw const FormatException('Unknown catalog add-on.'),
  };
}
