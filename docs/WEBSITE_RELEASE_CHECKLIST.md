# Website release-readiness checklist

This records the earlier design review. The [independent release record](WEBSITE_INDEPENDENT_RELEASE.md) governs the current candidate.


The owner accepted the creative direction at the local website checkpoint `fc2b1cc8e5a43f85968dbcf142853c75a6101bea`. Keep that baseline for the next owner review. Release approval is separate.

## Complete for independent review

- [x] Human-led photography, palette, typography, spacing and editorial layout carried forward from the accepted design.
- [x] Existing website and account handoff routes retained. Public account, trial, purchase, support and legal routes still communicate their current limits.
- [x] App captures encoded as lossless WebP. The decoded pixels match the accepted PNG captures. FAQ and compact navigation honour reduced motion. The startup background matches the page palette.
- [x] Page titles, social image metadata, sitemap, indexability and sensitive-route headers generated through a single route inventory. Local previews remain noindex.
- [x] Pricing structure stays ready for reviewed source data. The owner-only comparison consumes a local catalog file in a separate debug build. The public website uses pending prices and has no account or checkout requests.
- [x] Product claims and imagery remain traceable to real source or clearly identified synthetic examples. The site carries no blood pressure tracking imagery, copy or metadata.

## Remaining engineering dependencies

- [ ] Independent exact-head website review. Repeat the navigation, recovery, account deletion, pricing and return paths on supported native Safari/iOS, Android Chrome and Firefox. Validate against the supported browser matrix when it is signed off.
- [ ] Release-equivalent hosting evidence. Verify deep links, canonical URLs, redirect and 404 behaviour, response headers, loading performance on cold/mobile connections, and upgrade from the previously deployed service worker. Local builds and crawler checks cannot establish hosted behaviour.
- [ ] MSI consumer demo handoff. Review the exact app commit, synthetic test scope and genuine screen captures. Check that shown features are in the release scope, that labels and platform match, and that no personal information or unsupported clinical tracking appears. Retain the current captures pending that review.
- [ ] Commercial handoff. Obtain the independently approved customer-facing projection with display currency, tax, intervals and separate allowances. Verify trial eligibility and lifecycle, registration/login destinations, approved checkout initiation and return handling, and provider/entitlement reconciliation. Billing returns must remain informational until effective account state is checked in the consumer application.
- [ ] Support, privacy and legal handoff. Verify monitored channels, ownership, escalation, privacy request and deletion workflows, and approved privacy/terms copy. Retest each destination before linking it. The [governance evidence register](RELEASE_GOVERNANCE_EVIDENCE.md) tracks the detailed dependencies.

## Minor creative refinements

- [ ] Compare the existing app images with the MSI candidates once available. Keep typography and imagery treatment stable while the owner reviews.
- [ ] Collect owner feedback on crop, caption and small copy choices. Keep those changes optional to the engineering work.

## Owner decisions

- [ ] Select any replacement screenshots after product and accessibility review.
- [ ] Approve final customer-facing legal and commercial wording after evidence is available.
- [ ] Authorise release separately after independent QA and the applicable engineering gates pass.

## Local review

- Marketing site: `http://127.0.0.1:4185/`
- Owner-only catalog: `http://127.0.0.1:4186/`

For the debug catalog build, use `--target tool/catalog_design_preview.dart` with `--debug --dart-define-from-file=build/owner-catalog.defines.json`. The untracked, ignored JSON defines file contains one key, `CURAVAULT_REVIEW_CATALOG`, whose value is the approved-for-internal-review catalog serialized as a JSON string. Obtain the current file through the private commercial handoff. Keep the input and debug output local. The normal website target requires no catalog input.
