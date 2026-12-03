# CuraVault creative refinement review

This records the earlier design review. The [independent release record](WEBSITE_INDEPENDENT_RELEASE.md) governs the current candidate.


Baseline `8b374af104bcc612bea808653a17e2a3b753fe43`.

The homepage reads as a family health brand. The candid kitchen portrait, Fraunces headings and cream and sage palette give CuraVault a recognisable look. The referral, result and appointment examples make the benefit concrete. Keeping those elements stable gives the owner a clear basis for feedback.

| Area | Finding and refinement |
| --- | --- |
| Human imagery | The mother and daughter convey warmth without an exaggerated pose. The adult son and older woman show support across generations. The individual at home gives the product story a personal context. All three are generated lifestyle illustrations and appear without testimonials or endorsements. The existing crop and colour choices are retained. |
| Composition and typography | Full-bleed colour bands and alternating image/text sections give the pages room to breathe. Fraunces headings and Roboto body text stayed consistent. Spacing and the homepage sequence remain the visual baseline. |
| Navigation | The old Features route served two different user intents. For Families now has its own route, while Features explains the product and shows it in use. Both are reachable from desktop and compact navigation. The existing Features URL remains valid. |
| Mobile and calls to action | The app section now shows the phone first in the stacked layout and gives it more readable space. Editorial calls to action have 48-pixel minimum targets and an explicit keyboard-focus border. The mobile Back to top control moved into the page flow so that it cannot obscure copy. |
| Product screenshots | The shared screenshot component uses the same frame and visible device captions on home and Features. Screens are shown without crop. The desktop import workflow is identified separately from phone document entry. Both use synthetic records. |
| Pricing | Three pending tiers remain visible at either interval. One plain-language explanation replaces repeated allowance lists on the public page. The internal review still shows each distinct allowance and the reviewed design figures. Public checkout, trial activation and purchase remain unavailable. |

## Claims and media

The product wording was checked against the [claim and source inventory](WEBSITE_OWNER_REVIEW.md#product-accuracy) at consumer source commit `db4da7e2028424e74cb001d469f1a3245646c092`. Documents, profile separation, medication and vaccination records, and appointment preparation are described as record-keeping. AI explanation remains qualified by availability and verification against the original. Login, recovery, contact, privacy requests and billing-return pages continue to communicate their limits. No clinical monitoring, diagnostic, security-certification, outcome or runtime commercial claims were added.

Review covered website source, route metadata, the built website, rendered accessibility trees and the marketing imagery. Blood pressure tracking is absent. The media sheet contains the three original compositions at their larger size and both app captures. The 640-pixel images are size variants of the same compositions. The [asset register](WEBSITE_ASSET_REGISTER.md) records the source and rights basis.

## Local review pack

The screenshot pack lives at `build/owner-review/refinement/index.html`. It includes above-the-fold views at 320, 375, 768, 1024 and 1440 pixels for the homepage, Pricing, For Families and Features, and tall 375- and 1440-pixel captures showing the page sequence. It also contains the media sheet and the owner-only Annual pricing preview.

The current site is served on `http://127.0.0.1:4185/` and the internal catalog design on `http://127.0.0.1:4186/`. These are local review surfaces. The remaining owner decisions are whether the three photographs and app captures should remain in the release candidate, and whether the family and Features journeys read clearly. Separate commercial and legal review is still required before public launch.