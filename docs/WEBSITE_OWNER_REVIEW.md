# CuraVault website owner review

This records the earlier design review. The [independent release record](WEBSITE_INDEPENDENT_RELEASE.md) governs the current candidate.


The redesigned site starts from `ee53d0f9f10a40a3c2c8a192655aed02d08e77b8`, the local product-accuracy checkpoint over Website2 PR #8. The home sequence leads with the family proposition, then an everyday problem, three steps, lifestyle and product examples, privacy, plans, common questions and a final link to the walkthrough. The [creative concepts](WEBSITE_CREATIVE_CONCEPTS.html) show the three directions. The implementation uses the family-led hero, wellness palette and healthcare-style comparison rows.

## Local review

See the [creative refinement and QA review](WEBSITE_CREATIVE_REFINEMENT.md) for the latest owner pack.

- Website redesign at `http://127.0.0.1:4185/` with `/pricing`, `/how-it-works`, `/features`, `/for-families`, `/about` and `/support`.
- Internal pricing design at `http://127.0.0.1:4186/`.
- Earlier website candidate at `http://127.0.0.1:4184/`.
- Screenshots under `build/owner-review/`. The `compare` images pair equivalent desktop and mobile viewport captures.

The website build and internal catalog run on separate loopback ports. For the private catalog input and follow-up gates, see the [release checklist](WEBSITE_RELEASE_CHECKLIST.md). To rebuild both from this worktree using the existing MSI loopback helper:

```powershell
flutter build web --no-web-resources-cdn --pwa-strategy=none --output build/redesign-web
node tool/build_web_metadata.mjs build/redesign-web
flutter build web --debug --no-web-resources-cdn --pwa-strategy=none --target tool/catalog_design_preview.dart --dart-define-from-file=build/owner-catalog.defines.json --output build/redesign-catalog
node ../.msi-tooling/owner-preview-loopback.mjs 4185=build/redesign-web 4186=build/redesign-catalog
```

## Product accuracy

Evidence is app source and synthetic QA at consumer commit `db4da7e2028424e74cb001d469f1a3245646c092`, plus the desktop fixture described in the [asset register](WEBSITE_ASSET_REGISTER.md). Evidence shows implemented surfaces and informs copy. Runtime access and commercial inclusion are separate release decisions.

| Website wording | Consumer evidence and limit |
| --- | --- |
| Add and organise medical documents | `lib/pages/documents/documents_page.dart` and `document_create_sheet.dart`. The two on-site screenshots are real UI captures with synthetic data. Bulk import is a desktop web workflow. |
| Personal and family records | `lib/pages/profile/profiles_family_page.dart`, `lib/components/profile_switcher.dart` and `test/family_profile_precision_test.dart`. Family copy concerns separate profiles and permission. |
| Prepare for appointments and look back at earlier records | `lib/pages/appointments/appointments_page.dart`, `lib/components/dashboard/timeline_preview_card.dart` and `test/appointments_module_test.dart`. Copy describes finding records and gathering them for an appointment. |
| Medications and vaccinations | The medication and vaccination pages and services under `lib/pages` and `lib/services`. Copy describes records that a person can consult. |
| AI can help explain wording where available | The intake review and Health Assistant workspace source under `lib/pages/documents` and `lib/services/ai`. Copy asks people to check the original and consult their healthcare professional for advice. Runtime provider, quota and entitlements need separate clearance. |
| Privacy and account options | Existing website privacy, account deletion and recovery routes. The marketing site does not collect forms or make claims about certifications, encryption levels or regulatory compliance. |
| Health spending | The source contains a health-cost module. Public copy omits it until applicable release scope and runtime support are verified. |

The inaccurate dashboard mockups, legacy promotional asset, health scoring and clinical monitoring claims are absent from the redesign. Structured archive reconstruction is outside the advertised flow.

## Commercial and publication dependencies

The debug-only price design accepts the reviewed internal projection as a local build input. It includes Starter, Plus and Family, both intervals, storage and three separate monthly allowances, add-ons and trial direction. The public comparison uses pending prices and neutral allowance labels. Review figures and trial details before authorising customer display. Provider availability, tax, lifecycle wording, entitlement/cap behaviour, and safe consumer journeys require independent verification. Existing public catalog and checkout gates apply.

Owner review should settle the photography and brand treatment, product screenshot selection and any content changes before the publication decision. The remaining release dependencies include support/legal availability and the hosted response and service-worker upgrade checks recorded under [#101](https://github.com/stevebattmanersby/curavult-app/issues/101) and [#133](https://github.com/stevebattmanersby/curavult-app/issues/133).
