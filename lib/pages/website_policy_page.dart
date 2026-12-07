import 'package:flutter/material.dart';
import 'package:curavault_website/site/marketing_page.dart';

import 'package:curavault_website/nav.dart';
import 'package:curavault_website/site/site_link.dart';

class WebsitePolicyPage extends StatelessWidget {
  const WebsitePolicyPage(this.policy, {super.key});
  final String policy;
  @override
  Widget build(BuildContext context) {
    final content = policies[policy]!;
    return MarketingPage(
        title: content.$1,
        lead: 'Version dated 4 December 2026',
        children: [
          const SectionCard(
              child: Text(
                  'CuraVault is operated by CURA VAULT LIMITED, private company limited by shares, registered in Ireland, CRO 821462, incorporated 20 July 2026.')),
          if (policy == 'privacy' || policy == 'terms')
            const SiteLink(
                label: 'Company information', route: AppRoutes.company),
          if (policy == 'company' ||
              policy == 'privacy' ||
              policy == 'terms' ||
              policy == 'rights')
            const SiteLink(
                label: 'Contact CuraVault', route: AppRoutes.contact),
          for (final paragraph in content.$2)
            Padding(
                padding: const EdgeInsets.only(top: 18), child: Text(paragraph))
        ]);
  }
}

const policies = <String, (String, List<String>)>{
  'company': (
    'Company information',
    [
      'Registered office\nTooreen, Ballinderreen\nCo. Galway\nH91 C98C\nIreland',
    ],
  ),
  "privacy": (
    "Website Privacy Notice",
    [
      "Who we are. CuraVault is operated by CURA VAULT LIMITED, registered in Ireland under number 821462, with registered office details on the Company information page. We are responsible as controller for personal information we process in connection with this website. Use the Contact page for privacy enquiries and requests.",
      "What this notice covers. This notice covers the public marketing website, website correspondence and password-recovery handoff. The CuraVault application has a separate privacy notice explaining account and health-record processing. The website is not a clinical service. Please do not send medical records, passwords or recovery codes through general support channels.",
      "Information and purposes. When you visit, website hosting and security services may process IP address, browser and device information, requested routes, timestamps and diagnostic information to deliver the site, detect abuse and resolve technical problems. When you contact us, we process the contact information and content you provide to respond, manage requests and maintain appropriate records. A recovery link may carry a code or another credential. Query parameters can reach the hosting service when the link opens, even if the website then clears them from the browser address. Please keep recovery links private.",
      "Lawful bases. We use our legitimate interests in operating and securing the website and responding to general correspondence. Where relevant, we process information to take steps you request before a contract or to perform a contract. We process statutory requests as necessary to comply with our legal obligations. We ask you to keep health information out of ordinary correspondence.",
      "Recipients and transfers. Netlify hosts this website and Google Workspace provides our email service. We may disclose information where required by law. Our service providers may process information outside the European Economic Area. Their published data processing terms describe safeguards such as adequacy decisions and standard contractual clauses where applicable. You can contact us for details about the safeguards that apply and how to obtain a copy.",
      "Retention. For records we control, we consider the time required to investigate a website or security issue, resolve correspondence or a rights request, and keep a record of the outcome where needed for accountability, a dispute or a legal obligation. Hosting and email providers apply their own retention and backup settings. You can ask us how these criteria apply to a particular record.",
      "Rights. Subject to applicable conditions you may request access, rectification, erasure, restriction or portability, object to processing based on legitimate interests, and withdraw consent without affecting prior lawful processing. We may request proportionate evidence of identity. We aim to respond within the GDPR time limits (normally one month, with a permitted extension for complex requests and notice within the initial month). You may complain to the Irish Data Protection Commission (dataprotection.ie), or another competent supervisory authority. Use the Contact page to exercise your rights even if you cannot sign in.",
      "Updates. We will date material changes and provide appropriate notice before materially new processing. See the separate Cookie and Browser Storage Notice."
    ]
  ),
  "terms": (
    "Website Terms of Use",
    [
      "This website is operated by CURA VAULT LIMITED (CRO 821462, Ireland), with registered office details on the Company information page. It describes CuraVault, a personal health-information organisation service. Website content is general information, not medical advice or a promise that unreleased features, prices or subscriptions are available.",
      "Use the site lawfully. Do not interfere with its operation, attempt unauthorised access, misrepresent another person, or distribute malicious material. Content and trademarks are protected by applicable rights; you may view and use the site for legitimate personal information purposes. Third-party links do not imply endorsement. The website may change or be temporarily unavailable; we will exercise reasonable care and comply with mandatory legal obligations. Nothing in these terms excludes liability that cannot lawfully be excluded or limits statutory consumer or data-protection rights. Irish law applies subject to mandatory consumer protections and jurisdiction rights in your country of habitual residence where applicable. Use the Contact page for website enquiries. Application use and purchases, if available, are subject to separate terms and checkout disclosures."
    ]
  ),
  "cookies": (
    "Cookie and Browser Storage Notice",
    [
      "This marketing website does not use optional analytics, advertising or conversion tracking. Your browser may cache website files to load pages. If an earlier visit installed an older CuraVault website service worker, the website asks that worker to retire. You can clear locally held website data in your browser settings. This does not itself delete server-side account data. See the Website Privacy Notice for information about your rights."
    ]
  ),
  "medical": (
    "Medical Information Disclaimer",
    [
      "CuraVault is designed to help people organise, retrieve and review information they choose to record, and prepare for conversations with healthcare professionals. It is not a substitute for clinical assessment, diagnosis, treatment, professional advice, emergency monitoring or a clinician's medical record. Do not use it to decide whether to delay care or start, stop or change medication without qualified advice. Information may be missing, outdated, misread or inaccurate. Always check important facts, dates, doses, units and results against the original records and seek professional interpretation."
    ]
  ),
  "rights": (
    "Privacy requests and account deletion",
    [
      "Use the Contact page if you want to make a privacy request or ask about deleting your CuraVault account. You can contact us even if you cannot sign in. CURA VAULT LIMITED may ask you to verify your identity or authority through an agreed secure method before taking action. Please keep passwords, recovery codes and medical records out of email.",
      "Receiving a request does not complete account deletion or cancel a subscription.",
    ]
  ),
};
